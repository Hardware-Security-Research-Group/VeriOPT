// Step 1: Define the parameters and constants
module fft16_iterative #(
    parameter N = 16,
    parameter DATA_W = 12,
    parameter COEFF_W = 16,
    parameter GAIN_W = 4
) (
    input clk,
    input rst,
    input start,
    input mode, // 0: FFT, 1: IFFT
    input signed [DATA_W-1:0] data_real_in [0:N-1],
    input signed [DATA_W-1:0] data_imag_in [0:N-1],
    output signed [DATA_W+GAIN_W-1:0] data_real_out [0:N-1],
    output signed [DATA_W+GAIN_W-1:0] data_imag_out [0:N-1],
    output done
);

// Step 2: Design the butterfly unit
// Implement the butterfly unit to perform the complex multiplication
module butterfly_unit #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16
) (
    input signed [DATA_W-1:0] a_real,
    input signed [DATA_W-1:0] a_imag,
    input signed [DATA_W-1:0] b_real,
    input signed [DATA_W-1:0] b_imag,
    input signed [COEFF_W-1:0] w_real,
    input signed [COEFF_W-1:0] w_imag,
    output signed [DATA_W-1:0] out_real,
    output signed [DATA_W-1:0] out_imag
);
    // Compute sum and difference of inputs
    wire signed [DATA_W-1:0] sum_real = a_real + b_real;
    wire signed [DATA_W-1:0] sum_imag = a_imag + b_imag;
    wire signed [DATA_W-1:0] diff_real = a_real - b_real;
    wire signed [DATA_W-1:0] diff_imag = a_imag - b_imag;

    // Apply complex rotation using twiddle factor
    // Step 2.1: Multiply the difference by the twiddle factor
    wire signed [DATA_W+COEFF_W-1:0] rotated_real = (w_real * diff_real) - (w_imag * diff_imag);
    wire signed [DATA_W+COEFF_W-1:0] rotated_imag = (w_real * diff_imag) + (w_imag * diff_real);

    // Step 2.2: Assign the rotated values to the output
    assign out_real = sum_real;
    assign out_imag = sum_imag;
endmodule

// Step 3: Design the finite-state controller
// Implement the finite-state machine to control the data flow
reg [3:0] state;
reg [3:0] next_state;
reg done_reg;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= 0;
        done_reg <= 0;
    end else begin
        state <= next_state;
        done_reg <= (state == 4'b1111);
    end
end

always @(*) begin
    case (state)
        4'b0000: next_state = (start) ? 4'b0001 : 4'b0000;
        4'b0001: next_state = 4'b0010;
        4'b0010: next_state = 4'b0011;
        4'b0011: next_state = 4'b0100;
        4'b0100: next_state = 4'b0101;
        4'b0101: next_state = 4'b0110;
        4'b0110: next_state = 4'b0111;
        4'b0111: next_state = 4'b1000;
        4'b1000: next_state = 4'b1001;
        4'b1001: next_state = 4'b1010;
        4'b1010: next_state = 4'b1011;
        4'b1011: next_state = 4'b1100;
        4'b1100: next_state = 4'b1101;
        4'b1101: next_state = 4'b1110;
        4'b1110: next_state = 4'b1111;
        4'b1111: next_state = 4'b1111;
    endcase
end

// Step 4: Implement the twiddle factor ROM
// Initialize the twiddle factors
reg signed [COEFF_W-1:0] w_real [0:N-1];
reg signed [COEFF_W-1:0] w_imag [0:N-1];

always @(posedge clk) begin
    // Initialize twiddle factors
    w_real[0] = 16'd1;
    w_imag[0] = 16'd0;
    w_real[1] = 16'd0;
    w_imag[1] = 16'd1;
    w_real[2] = 16'd-1;
    w_imag[2] = 16'd0;
    w_real[3] = 16'd0;
    w_imag[3] = 16'd-1;
    // Compute twiddle factors for remaining stages
    for (int i = 4; i < N; i++) begin
        w_real[i] = w_real[i-4];
        w_imag[i] = w_imag[i-4];
    end
end

// Step 5: Implement the data input and output interfaces
// Load input data
reg signed [DATA_W-1:0] data_real [0:N-1];
reg signed [DATA_W-1:0] data_imag [0:N-1];

always @(posedge clk) begin
    // Load input data
    for (int i = 0; i < N; i++) begin
        data_real[i] = data_real_in[i];
        data_imag[i] = data_imag_in[i];
    end
end

// Step 6: Implement the scaling and normalization logic
// Scale output data
reg signed [DATA_W+GAIN_W-1:0] scaled_data_real [0:N-1];
reg signed [DATA_W+GAIN_W-1:0] scaled_data_imag [0:N-1];

always @(posedge clk) begin
    // Scale output data
    for (int i = 0; i < N; i++) begin
        scaled_data_real[i] = data_real[i] << GAIN_W;
        scaled_data_imag[i] = data_imag[i] << GAIN_W;
    end
    // Normalize output data for IFFT mode
    if (mode) begin
        for (int i = 0; i < N; i++) begin
            scaled_data_real[i] = scaled_data_real[i] / N;
            scaled_data_imag[i] = scaled_data_imag[i] / N;
        end
    end
end

// Step 7: Integrate the components and test the design
// Fix 1: Instantiate the butterfly unit multiple times using a generate statement
genvar i;
generate
    for (i = 0; i < N; i++) begin
        butterfly_unit bu(
            .a_real(data_real[i]),
            .a_imag(data_imag[i]),
            .b_real(data_real[(i+1)%N]),
            .b_imag(data_imag[(i+1)%N]),
            .w_real(w_real[i]),
            .w_imag(w_imag[i]),
            .out_real(scaled_data_real[i]),
            .out_imag(scaled_data_imag[i])
        );
    end
endgenerate

// Fix 2: Assign the output of the butterfly unit to the output of the module
assign data_real_out = scaled_data_real;
assign data_imag_out = scaled_data_imag;
assign done = done_reg;
endmodule
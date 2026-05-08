// Step 1: Define the parameters and module interface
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
    // Implement the sum/difference and complex rotation logic
    assign out_real = (a_real + b_real * w_real - b_imag * w_imag);
    assign out_imag = (a_imag + b_real * w_imag + b_imag * w_real);
endmodule

// Step 3: Design the finite-state controller
reg [3:0] state;
reg [3:0] next_state;
reg [3:0] stage;
reg [3:0] next_stage;
reg start_pulse;
reg done_pulse;

always @(*) begin
    // Define the states and transitions of the FSM
    case (state)
        4'd0: begin
            if (start) next_state = 4'd1;
            else next_state = 4'd0;
        end
        4'd1: begin
            next_state = 4'd2;
        end
        4'd2: begin
            if (stage == 4'd4) next_state = 4'd3;
            else next_state = 4'd2;
        end
        4'd3: begin
            next_state = 4'd0;
        end
    endcase
end

always @(posedge clk or negedge rst) begin
    if (!rst) state <= 4'd0;
    else state <= next_state;
end

always @(posedge clk or negedge rst) begin
    if (!rst) stage <= 4'd0;
    else if (state == 4'd2) stage <= stage + 1'd1;
    else stage <= 4'd0;
end

// Step 4: Implement the twiddle factor ROM
reg [COEFF_W-1:0] w_real [0:N-1];
reg [COEFF_W-1:0] w_imag [0:N-1];

always @(*) begin
    // Initialize the twiddle factors
    for (int i = 0; i < N; i++) begin
        w_real[i] = $cos(i * 2 * 3.14159 / N);
        w_imag[i] = $sin(i * 2 * 3.14159 / N);
    end
end

// Step 5: Implement the data processing logic
reg [DATA_W-1:0] data_real [0:N-1];
reg [DATA_W-1:0] data_imag [0:N-1];
reg [DATA_W-1:0] temp_real [0:N-1];
reg [DATA_W-1:0] temp_imag [0:N-1];

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        for (int i = 0; i < N; i++) begin
            data_real[i] <= data_real_in[i];
            data_imag[i] <= data_imag_in[i];
        end
    end
    else if (state == 4'd2) begin
        // Iterate over log2(N) stages
        for (int i = 0; i < N/2; i++) begin
            // Apply the butterfly unit and twiddle factors
            butterfly_unit bu(
                .a_real(data_real[i]),
                .a_imag(data_imag[i]),
                .b_real(data_real[i + N/2]),
                .b_imag(data_imag[i + N/2]),
                .w_real(w_real[i]),
                .w_imag(w_imag[i]),
                .out_real(temp_real[i]),
                .out_imag(temp_imag[i])
            );
            data_real[i] <= temp_real[i];
            data_imag[i] <= temp_imag[i];
        end
    end
end

// Step 6: Implement the output scaling and normalization
reg [DATA_W+GAIN_W-1:0] out_real [0:N-1];
reg [DATA_W+GAIN_W-1:0] out_imag [0:N-1];

always @(*) begin
    // Apply the appropriate scaling and normalization
    for (int i = 0; i < N; i++) begin
        out_real[i] = data_real[i] << GAIN_W;
        out_imag[i] = data_imag[i] << GAIN_W;
    end
end

// Step 7: Implement the done signal logic
reg done_reg;

always @(posedge clk or negedge rst) begin
    if (!rst) done_reg <= 1'd0;
    else if (state == 4'd3) done_reg <= 1'd1;
    else done_reg <= 1'd0;
end

assign done = done_reg;

// Output the results
assign data_real_out = out_real;
assign data_imag_out = out_imag;

endmodule
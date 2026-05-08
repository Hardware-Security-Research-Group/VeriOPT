// Define the butterfly module at the top level
module butterfly #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16
) (
    input clk, // Added clk as an input
    input rst, // Added rst as an input
    input signed [DATA_W-1:0] real_in1,
    input signed [DATA_W-1:0] imag_in1,
    input signed [DATA_W-1:0] real_in2,
    input signed [DATA_W-1:0] imag_in2,
    input signed [COEFF_W-1:0] twiddle_real,
    input signed [COEFF_W-1:0] twiddle_imag,
    output signed [DATA_W-1:0] real_out1,
    output signed [DATA_W-1:0] imag_out1,
    output signed [DATA_W-1:0] real_out2,
    output signed [DATA_W-1:0] imag_out2
);
    // Compute sum and difference of two complex inputs
    wire signed [DATA_W-1:0] sum_real = real_in1 + real_in2;
    wire signed [DATA_W-1:0] sum_imag = imag_in1 + imag_in2;
    wire signed [DATA_W-1:0] diff_real = real_in1 - real_in2;
    wire signed [DATA_W-1:0] diff_imag = imag_in1 - imag_in2;

    // Apply complex rotation using twiddle factor
    reg signed [DATA_W-1:0] rotated_real;
    reg signed [DATA_W-1:0] rotated_imag;
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            rotated_real <= 0;
            rotated_imag <= 0;
        end else begin
            rotated_real <= diff_real * twiddle_real - diff_imag * twiddle_imag;
            rotated_imag <= diff_real * twiddle_imag + diff_imag * twiddle_real;
        end
    end

    // Assign outputs
    assign real_out1 = sum_real;
    assign imag_out1 = sum_imag;
    assign real_out2 = rotated_real;
    assign imag_out2 = rotated_imag;
endmodule

// Define the fft16_iterative module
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

// Step 1: Define the parameters and constants
reg [3:0] state; // 4 states for 16-point FFT/IFFT
reg [3:0] stage; // Current stage
reg [3:0] pair; // Current pair

// Step 2: Implement the finite-state controller
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= 0;
        stage <= 0;
        pair <= 0;
    end else begin
        case (state)
            0: begin // Idle state
                if (start) begin
                    state <= 1;
                    stage <= 0;
                    pair <= 0;
                end
            end
            1: begin // Processing state
                if (pair == 2**stage - 1) begin
                    if (stage == 3) begin // Last stage
                        state <= 2;
                    end else begin
                        state <= 1;
                        stage <= stage + 1;
                        pair <= 0;
                    end
                end else begin
                    state <= 1;
                    pair <= pair + 1;
                end
            end
            2: begin // Done state
                state <= 0;
            end
        endcase
    end
end

// Step 3: Implement the twiddle factor ROM
reg signed [COEFF_W-1:0] twiddle_real;
reg signed [COEFF_W-1:0] twiddle_imag;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        twiddle_real <= 0;
        twiddle_imag <= 0;
    end else begin
        case (stage)
            0: begin
                twiddle_real <= 1;
                twiddle_imag <= 0;
            end
            1: begin
                twiddle_real <= {COEFF_W{1'b1}};
                twiddle_imag <= {COEFF_W{1'b1}};
            end
            2: begin
                twiddle_real <= {COEFF_W{1'b1}};
                twiddle_imag <= {COEFF_W{1'b0}};
            end
            3: begin
                twiddle_real <= {COEFF_W{1'b0}};
                twiddle_imag <= {COEFF_W{1'b1}};
            end
        endcase
    end
end

// Step 4: Implement the data input and output logic
reg signed [DATA_W-1:0] real_in1;
reg signed [DATA_W-1:0] imag_in1;
reg signed [DATA_W-1:0] real_in2;
reg signed [DATA_W-1:0] imag_in2;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        real_in1 <= 0;
        imag_in1 <= 0;
        real_in2 <= 0;
        imag_in2 <= 0;
    end else begin
        case (pair)
            0: begin
                real_in1 <= data_real_in[0];
                imag_in1 <= data_imag_in[0];
                real_in2 <= data_real_in[1];
                imag_in2 <= data_imag_in[1];
            end
            1: begin
                real_in1 <= data_real_in[2];
                imag_in1 <= data_imag_in[2];
                real_in2 <= data_real_in[3];
                imag_in2 <= data_imag_in[3];
            end
            // ...
        endcase
    end
end

// Step 5: Implement the scaling logic
reg signed [DATA_W+GAIN_W-1:0] scaled_real;
reg signed [DATA_W+GAIN_W-1:0] scaled_imag;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        scaled_real <= 0;
        scaled_imag <= 0;
    end else begin
        scaled_real <= real_in1 * {GAIN_W{1'b1}};
        scaled_imag <= imag_in1 * {GAIN_W{1'b1}};
    end
end

// Step 6: Implement the IFFT mode
reg signed [COEFF_W-1:0] twiddle_real_ifft;
reg signed [COEFF_W-1:0] twiddle_imag_ifft;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        twiddle_real_ifft <= 0;
        twiddle_imag_ifft <= 0;
    end else begin
        if (mode == 1) begin // IFFT mode
            twiddle_real_ifft <= twiddle_real;
            twiddle_imag_ifft <= -twiddle_imag;
        end else begin
            twiddle_real_ifft <= twiddle_real;
            twiddle_imag_ifft <= twiddle_imag;
        end
    end
end

// Step 7: Implement the done signal logic
reg done_reg;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        done_reg <= 0;
    end else begin
        if (state == 2) begin
            done_reg <= 1;
        end else begin
            done_reg <= 0;
        end
    end
end

assign done = done_reg;

// Step 8: Implement the reset logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= 0;
        stage <= 0;
        pair <= 0;
        real_in1 <= 0;
        imag_in1 <= 0;
        real_in2 <= 0;
        imag_in2 <= 0;
        twiddle_real <= 0;
        twiddle_imag <= 0;
        twiddle_real_ifft <= 0;
        twiddle_imag_ifft <= 0;
        scaled_real <= 0;
        scaled_imag <= 0;
        done_reg <= 0;
    end
end

// Instantiate the butterfly unit
butterfly b(
    .clk(clk), // Added clk as an input
    .rst(rst), // Added rst as an input
    .real_in1(real_in1),
    .imag_in1(imag_in1),
    .real_in2(real_in2),
    .imag_in2(imag_in2),
    .twiddle_real(twiddle_real_ifft),
    .twiddle_imag(twiddle_imag_ifft),
    .real_out1(data_real_out[0]),
    .imag_out1(data_imag_out[0]),
    .real_out2(data_real_out[1]),
    .imag_out2(data_imag_out[1])
);

// Assign outputs
assign data_real_out[2] = 0;
assign data_imag_out[2] = 0;
assign data_real_out[3] = 0;
assign data_imag_out[3] = 0;
// ...

endmodule
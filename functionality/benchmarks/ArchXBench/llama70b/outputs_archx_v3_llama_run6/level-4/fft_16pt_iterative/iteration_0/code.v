// Define the parameters and inputs/outputs (Implementation Step 1)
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

// Define the butterfly unit (Implementation Step 2)
module butterfly_unit #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16,
    parameter GAIN_W = 4
) (
    input signed [DATA_W-1:0] a_real,
    input signed [DATA_W-1:0] a_imag,
    input signed [DATA_W-1:0] b_real,
    input signed [DATA_W-1:0] b_imag,
    input signed [COEFF_W-1:0] twiddle_real,
    input signed [COEFF_W-1:0] twiddle_imag,
    output signed [DATA_W+GAIN_W-1:0] out_real,
    output signed [DATA_W+GAIN_W-1:0] out_imag
);
    // Compute the sum and difference of the two complex inputs
    wire signed [DATA_W-1:0] sum_real = a_real + b_real;
    wire signed [DATA_W-1:0] sum_imag = a_imag + b_imag;
    wire signed [DATA_W-1:0] diff_real = a_real - b_real;
    wire signed [DATA_W-1:0] diff_imag = a_imag - b_imag;

    // Apply the complex rotation using the twiddle factor
    wire signed [DATA_W+GAIN_W-1:0] rotated_real = diff_real * twiddle_real - diff_imag * twiddle_imag;
    wire signed [DATA_W+GAIN_W-1:0] rotated_imag = diff_real * twiddle_imag + diff_imag * twiddle_real;

    // Output the resulting complex number
    assign out_real = sum_real;
    assign out_imag = sum_imag;
endmodule

// Define the finite-state controller (Implementation Step 3)
reg [3:0] state;
reg [3:0] stage;
reg [3:0] pair;
reg done_reg;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= 0;
        stage <= 0;
        pair <= 0;
        done_reg <= 0;
    end else if (start) begin
        state <= 1;
        stage <= 0;
        pair <= 0;
        done_reg <= 0;
    end else if (state == 1) begin
        // Iterate over the log2(N) stages
        if (stage < 4) begin
            state <= 2;
        end else begin
            state <= 3;
        end
    end else if (state == 2) begin
        // Process each pair of complex numbers
        if (pair < 8) begin
            pair <= pair + 1;
        end else begin
            stage <= stage + 1;
            pair <= 0;
            state <= 1;
        end
    end else if (state == 3) begin
        done_reg <= 1;
    end
end

// Define the twiddle factor ROM (Implementation Step 4)
reg [COEFF_W-1:0] twiddle_real;
reg [COEFF_W-1:0] twiddle_imag;
always @(posedge clk) begin
    case (stage)
        0: begin
            twiddle_real <= 16'd1;
            twiddle_imag <= 16'd0;
        end
        1: begin
            twiddle_real <= 16'd15;
            twiddle_imag <= 16'd0;
        end
        2: begin
            twiddle_real <= 16'd8;
            twiddle_imag <= 16'd8;
        end
        3: begin
            twiddle_real <= 16'd1;
            twiddle_imag <= 16'd15;
        end
    endcase
end

// Implement the iterative control (Implementation Step 5)
reg [DATA_W-1:0] a_real;
reg [DATA_W-1:0] a_imag;
reg [DATA_W-1:0] b_real;
reg [DATA_W-1:0] b_imag;
always @(posedge clk) begin
    case (pair)
        0: begin
            a_real <= data_real_in[0];
            a_imag <= data_imag_in[0];
            b_real <= data_real_in[1];
            b_imag <= data_imag_in[1];
        end
        1: begin
            a_real <= data_real_in[2];
            a_imag <= data_imag_in[2];
            b_real <= data_real_in[3];
            b_imag <= data_imag_in[3];
        end
        2: begin
            a_real <= data_real_in[4];
            a_imag <= data_imag_in[4];
            b_real <= data_real_in[5];
            b_imag <= data_imag_in[5];
        end
        3: begin
            a_real <= data_real_in[6];
            a_imag <= data_imag_in[6];
            b_real <= data_real_in[7];
            b_imag <= data_imag_in[7];
        end
        4: begin
            a_real <= data_real_in[8];
            a_imag <= data_imag_in[8];
            b_real <= data_real_in[9];
            b_imag <= data_imag_in[9];
        end
        5: begin
            a_real <= data_real_in[10];
            a_imag <= data_imag_in[10];
            b_real <= data_real_in[11];
            b_imag <= data_imag_in[11];
        end
        6: begin
            a_real <= data_real_in[12];
            a_imag <= data_imag_in[12];
            b_real <= data_real_in[13];
            b_imag <= data_imag_in[13];
        end
        7: begin
            a_real <= data_real_in[14];
            a_imag <= data_imag_in[14];
            b_real <= data_real_in[15];
            b_imag <= data_imag_in[15];
        end
    endcase
end

// Implement the butterfly unit (Implementation Step 6)
reg [DATA_W+GAIN_W-1:0] out_real;
reg [DATA_W+GAIN_W-1:0] out_imag;
butterfly_unit #(
    .DATA_W(DATA_W),
    .COEFF_W(COEFF_W),
    .GAIN_W(GAIN_W)
) butterfly_unit_inst (
    .a_real(a_real),
    .a_imag(a_imag),
    .b_real(b_real),
    .b_imag(b_imag),
    .twiddle_real(twiddle_real),
    .twiddle_imag(twiddle_imag),
    .out_real(out_real),
    .out_imag(out_imag)
);

// Implement the output scaling (Implementation Step 7)
reg [DATA_W+GAIN_W-1:0] scaled_real;
reg [DATA_W+GAIN_W-1:0] scaled_imag;
always @(posedge clk) begin
    scaled_real <= out_real >>> GAIN_W;
    scaled_imag <= out_imag >>> GAIN_W;
end

// Implement the IFFT mode (Implementation Step 8)
reg [DATA_W+GAIN_W-1:0] ifft_real;
reg [DATA_W+GAIN_W-1:0] ifft_imag;
always @(posedge clk) begin
    if (mode) begin
        ifft_real <= scaled_real;
        ifft_imag <= -scaled_imag;
    end else begin
        ifft_real <= scaled_real;
        ifft_imag <= scaled_imag;
    end
end

// Assign the outputs (Implementation Step 9)
assign data_real_out[0] = ifft_real;
assign data_imag_out[0] = ifft_imag;
assign done = done_reg;

// Assign the remaining outputs
assign data_real_out[1] = ifft_real;
assign data_imag_out[1] = ifft_imag;
assign data_real_out[2] = ifft_real;
assign data_imag_out[2] = ifft_imag;
assign data_real_out[3] = ifft_real;
assign data_imag_out[3] = ifft_imag;
assign data_real_out[4] = ifft_real;
assign data_imag_out[4] = ifft_imag;
assign data_real_out[5] = ifft_real;
assign data_imag_out[5] = ifft_imag;
assign data_real_out[6] = ifft_real;
assign data_imag_out[6] = ifft_imag;
assign data_real_out[7] = ifft_real;
assign data_imag_out[7] = ifft_imag;
assign data_real_out[8] = ifft_real;
assign data_imag_out[8] = ifft_imag;
assign data_real_out[9] = ifft_real;
assign data_imag_out[9] = ifft_imag;
assign data_real_out[10] = ifft_real;
assign data_imag_out[10] = ifft_imag;
assign data_real_out[11] = ifft_real;
assign data_imag_out[11] = ifft_imag;
assign data_real_out[12] = ifft_real;
assign data_imag_out[12] = ifft_imag;
assign data_real_out[13] = ifft_real;
assign data_imag_out[13] = ifft_imag;
assign data_real_out[14] = ifft_real;
assign data_imag_out[14] = ifft_imag;
assign data_real_out[15] = ifft_real;
assign data_imag_out[15] = ifft_imag;

endmodule
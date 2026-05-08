`timescale 1ns/1ns

// Butterfly unit for computing complex sum/difference with twiddle factor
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
    output signed [DATA_W+GAIN_W-1:0] out_real_1,
    output signed [DATA_W+GAIN_W-1:0] out_imag_1,
    output signed [DATA_W+GAIN_W-1:0] out_real_2,
    output signed [DATA_W+GAIN_W-1:0] out_imag_2
);
    // Perform the butterfly computation
    // Calculate: a + b, a - b * twiddle
    wire signed [DATA_W+COEFF_W-1:0] b_real_scaled, b_imag_scaled;
    assign b_real_scaled = (b_real * twiddle_real - b_imag * twiddle_imag) >>> (COEFF_W - GAIN_W);
    assign b_imag_scaled = (b_real * twiddle_imag + b_imag * twiddle_real) >>> (COEFF_W - GAIN_W);

    assign out_real_1 = a_real + b_real_scaled;
    assign out_imag_1 = a_imag + b_imag_scaled;
    assign out_real_2 = a_real - b_real_scaled;
    assign out_imag_2 = a_imag - b_imag_scaled;
endmodule

// Twiddle factor ROM
module twiddle_rom #(
    parameter N = 16,
    parameter COEFF_W = 16
) (
    input [3:0] addr,
    input mode, // 0: FFT, 1: IFFT
    output reg signed [COEFF_W-1:0] twiddle_real,
    output reg signed [COEFF_W-1:0] twiddle_imag
);
    // Twiddle factor values, precomputed
    reg signed [COEFF_W-1:0] twiddle_real_rom [0:N/2-1];
    reg signed [COEFF_W-1:0] twiddle_imag_rom [0:N/2-1];

    initial begin
        // Initialize twiddle factors for FFT
        // Values are example and should be replaced with actual precomputed values
        twiddle_real_rom[0] = 16'h4000; // cos(0)
        twiddle_imag_rom[0] = 16'h0000; // sin(0)
        // Initialize the rest of the table...
    end

    always @(*) begin
        if (mode == 0) begin // FFT
            twiddle_real = twiddle_real_rom[addr];
            twiddle_imag = twiddle_imag_rom[addr];
        end else begin // IFFT (complex conjugate)
            twiddle_real = twiddle_real_rom[addr];
            twiddle_imag = -twiddle_imag_rom[addr];
        end
    end
endmodule

// Main FFT/IFFT module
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
    output reg signed [DATA_W+GAIN_W-1:0] data_real_out [0:N-1],
    output reg signed [DATA_W+GAIN_W-1:0] data_imag_out [0:N-1],
    output reg done
);
    // Registers for internal state and control
    reg [3:0] stage;
    reg [3:0] butterfly_index;
    reg [3:0] addr;
    reg processing;

    // Intermediate storage for butterfly results
    wire signed [DATA_W+GAIN_W-1:0] butterfly_out_real_1, butterfly_out_imag_1;
    wire signed [DATA_W+GAIN_W-1:0] butterfly_out_real_2, butterfly_out_imag_2;

    // Twiddle factor wires
    wire signed [COEFF_W-1:0] twiddle_real;
    wire signed [COEFF_W-1:0] twiddle_imag;

    // Twiddle ROM instance
    twiddle_rom #(.N(N), .COEFF_W(COEFF_W)) twiddle_inst (
        .addr(addr),
        .mode(mode),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag)
    );

    // Butterfly unit instance
    butterfly_unit #(.DATA_W(DATA_W), .COEFF_W(COEFF_W), .GAIN_W(GAIN_W)) butterfly_inst (
        .a_real(data_real_in[butterfly_index]),
        .a_imag(data_imag_in[butterfly_index]),
        .b_real(data_real_in[butterfly_index + N/2]),
        .b_imag(data_imag_in[butterfly_index + N/2]),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag),
        .out_real_1(butterfly_out_real_1),
        .out_imag_1(butterfly_out_imag_1),
        .out_real_2(butterfly_out_real_2),
        .out_imag_2(butterfly_out_imag_2)
    );

    // FSM and control logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset state
            stage <= 0;
            butterfly_index <= 0;
            addr <= 0;
            processing <= 0;
            done <= 0;
        end else if (start && !processing) begin
            // Start processing
            processing <= 1;
            stage <= 0;
            butterfly_index <= 0;
            addr <= 0;
            done <= 0;
        end else if (processing) begin
            // Processing stages
            if (stage < $clog2(N)) begin
                if (butterfly_index < N/2) begin
                    // Perform butterfly computation and store results
                    data_real_out[butterfly_index] <= butterfly_out_real_1;
                    data_imag_out[butterfly_index] <= butterfly_out_imag_1;
                    data_real_out[butterfly_index + N/2] <= butterfly_out_real_2;
                    data_imag_out[butterfly_index + N/2] <= butterfly_out_imag_2;

                    butterfly_index <= butterfly_index + 1;
                    addr <= addr + 1;
                end else begin
                    // Move to the next stage
                    stage <= stage + 1;
                    butterfly_index <= 0;
                    addr <= 0;
                end
            end else begin
                // Processing complete
                processing <= 0;
                done <= 1;
            end
        end
    end
endmodule
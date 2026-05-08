`timescale 1ns/1ps

// Butterfly Unit Module
module butterfly_unit #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16
)(
    input signed [DATA_W-1:0] a_real,
    input signed [DATA_W-1:0] a_imag,
    input signed [DATA_W-1:0] b_real,
    input signed [DATA_W-1:0] b_imag,
    input signed [COEFF_W-1:0] twiddle_real,
    input signed [COEFF_W-1:0] twiddle_imag,
    output signed [DATA_W:0] sum_real,
    output signed [DATA_W:0] sum_imag,
    output signed [DATA_W:0] diff_real,
    output signed [DATA_W:0] diff_imag
);
    // Perform butterfly computation
    assign sum_real = a_real + b_real;
    assign sum_imag = a_imag + b_imag;
    assign diff_real = a_real - b_real;
    assign diff_imag = a_imag - b_imag;
endmodule

// Twiddle Factor ROM Module
module twiddle_rom #(
    parameter N = 16,
    parameter COEFF_W = 16
)(
    input [3:0] index,
    input mode, // 0: FFT, 1: IFFT
    output signed [COEFF_W-1:0] twiddle_real,
    output signed [COEFF_W-1:0] twiddle_imag
);
    // Precomputed twiddle factors for N=16 in Q15 format
    reg signed [COEFF_W-1:0] twiddle_real_rom [0:N/2-1];
    reg signed [COEFF_W-1:0] twiddle_imag_rom [0:N/2-1];

    // Initialize twiddle factors with actual values
    initial begin
        twiddle_real_rom[0] = 16'h7FFF; twiddle_imag_rom[0] = 16'h0000; // 1.0 + j0.0
        twiddle_real_rom[1] = 16'h5A82; twiddle_imag_rom[1] = 16'hA57E; // cos(pi/4) + jsin(pi/4)
        twiddle_real_rom[2] = 16'h0000; twiddle_imag_rom[2] = 16'h8000; // j1.0
        twiddle_real_rom[3] = 16'hA57E; twiddle_imag_rom[3] = 16'hA57E; // cos(3pi/4) + jsin(3pi/4)
        twiddle_real_rom[4] = 16'h8000; twiddle_imag_rom[4] = 16'h0000; // -1.0 + j0.0
        twiddle_real_rom[5] = 16'hA57E; twiddle_imag_rom[5] = 16'h5A82; // cos(5pi/4) + jsin(5pi/4)
        twiddle_real_rom[6] = 16'h0000; twiddle_imag_rom[6] = 16'h7FFF; // j-1.0
        twiddle_real_rom[7] = 16'h5A82; twiddle_imag_rom[7] = 16'h5A82; // cos(7pi/4) + jsin(7pi/4)
    end

    // Assign twiddle factors for FFT/IFFT mode
    assign twiddle_real = twiddle_real_rom[index];
    assign twiddle_imag = mode ? -twiddle_imag_rom[index] : twiddle_imag_rom[index]; // Conjugate for IFFT
endmodule

// Main FFT/IFFT Module
module fft16_iterative #(
    parameter N = 16,
    parameter DATA_W = 12,
    parameter COEFF_W = 16,
    parameter GAIN_W = 4
)(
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
    // Declare internal registers
    reg [3:0] stage_counter;
    reg [3:0] butterfly_counter;
    reg signed [COEFF_W-1:0] twiddle_real;
    reg signed [COEFF_W-1:0] twiddle_imag;
    reg signed [DATA_W:0] data_real_buffer [0:N-1];
    reg signed [DATA_W:0] data_imag_buffer [0:N-1];
    
    wire signed [DATA_W:0] sum_real, sum_imag, diff_real, diff_imag;

    // Instantiate twiddle factor ROM
    twiddle_rom #(.N(N), .COEFF_W(COEFF_W)) twiddle_rom_inst (
        .index(butterfly_counter),
        .mode(mode),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag)
    );

    // Instantiate butterfly unit
    butterfly_unit #(.DATA_W(DATA_W), .COEFF_W(COEFF_W)) butterfly_inst (
        .a_real(data_real_buffer[butterfly_counter]),
        .a_imag(data_imag_buffer[butterfly_counter]),
        .b_real(data_real_buffer[butterfly_counter + N/2]),
        .b_imag(data_imag_buffer[butterfly_counter + N/2]),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag),
        .sum_real(sum_real),
        .sum_imag(sum_imag),
        .diff_real(diff_real),
        .diff_imag(diff_imag)
    );

    // FSM for control
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            stage_counter <= 0;
            butterfly_counter <= 0;
            done <= 0;
        end else if (start) begin
            // Load input data into buffers on start
            if (stage_counter == 0 && butterfly_counter == 0) begin
                for (integer i = 0; i < N; i = i + 1) begin
                    data_real_buffer[i] <= data_real_in[i];
                    data_imag_buffer[i] <= data_imag_in[i];
                end
            end

            // Process each stage
            if (stage_counter < $clog2(N)) begin
                if (butterfly_counter < N/2) begin
                    // Perform butterfly operation
                    data_real_buffer[butterfly_counter] <= sum_real;
                    data_imag_buffer[butterfly_counter] <= sum_imag;
                    data_real_buffer[butterfly_counter + N/2] <= diff_real;
                    data_imag_buffer[butterfly_counter + N/2] <= diff_imag;
                    butterfly_counter <= butterfly_counter + 1;
                end else begin
                    butterfly_counter <= 0;
                    stage_counter <= stage_counter + 1;
                end
            end else begin
                // Assign outputs and finish
                for (integer i = 0; i < N; i = i + 1) begin
                    data_real_out[i] <= data_real_buffer[i] >>> GAIN_W;
                    data_imag_out[i] <= data_imag_buffer[i] >>> GAIN_W;
                end
                done <= 1;
            end
        end
    end
endmodule
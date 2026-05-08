`timescale 1ns / 1ps

// Butterfly Unit Module
module butterfly_unit #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16,
    parameter GAIN_W = 4
) (
    input signed [DATA_W-1:0] real_in1,
    input signed [DATA_W-1:0] imag_in1,
    input signed [DATA_W-1:0] real_in2,
    input signed [DATA_W-1:0] imag_in2,
    input signed [COEFF_W-1:0] twiddle_real,
    input signed [COEFF_W-1:0] twiddle_imag,
    output signed [DATA_W+GAIN_W-1:0] real_out1,
    output signed [DATA_W+GAIN_W-1:0] imag_out1,
    output signed [DATA_W+GAIN_W-1:0] real_out2,
    output signed [DATA_W+GAIN_W-1:0] imag_out2
);
    // Compute sum and difference
    wire signed [DATA_W:0] real_sum = real_in1 + real_in2;
    wire signed [DATA_W:0] imag_sum = imag_in1 + imag_in2;
    wire signed [DATA_W:0] real_diff = real_in1 - real_in2;
    wire signed [DATA_W:0] imag_diff = imag_in1 - imag_in2;

    // Apply complex multiplication with twiddle factors
    assign real_out1 = real_sum;
    assign imag_out1 = imag_sum;
    assign real_out2 = (real_diff * twiddle_real - imag_diff * twiddle_imag) >>> COEFF_W;
    assign imag_out2 = (real_diff * twiddle_imag + imag_diff * twiddle_real) >>> COEFF_W;
endmodule

// Twiddle Factor ROM
module twiddle_rom #(
    parameter N = 16,
    parameter COEFF_W = 16
) (
    input [3:0] addr,
    input mode, // 0: FFT, 1: IFFT
    output reg signed [COEFF_W-1:0] twiddle_real,
    output reg signed [COEFF_W-1:0] twiddle_imag
);
    // Precomputed twiddle factors for FFT and IFFT
    // Example values; actual values need to be calculated
    reg signed [COEFF_W-1:0] twiddle_rom_real [0:N/2-1];
    reg signed [COEFF_W-1:0] twiddle_rom_imag [0:N/2-1];

    initial begin
        // Initialize twiddle factor arrays
        // Example values; replace with actual precomputed ones
        twiddle_rom_real[0] = 16'h7FFF; twiddle_rom_imag[0] = 16'h0000;
        twiddle_rom_real[1] = 16'h7641; twiddle_rom_imag[1] = 16'hC000;
        // ... (Populate the rest based on N/2 twiddle factors)
    end

    always @(*) begin
        if (mode == 0) begin // FFT
            twiddle_real = twiddle_rom_real[addr];
            twiddle_imag = twiddle_rom_imag[addr];
        end else begin // IFFT
            twiddle_real = twiddle_rom_real[addr];
            twiddle_imag = -twiddle_rom_imag[addr];
        end
    end
endmodule

// Main FFT/IFFT Module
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

    // State machine states
    localparam IDLE = 0, LOAD = 1, COMPUTE = 2, DONE = 3;
    reg [1:0] state = IDLE;

    // Internal buffers for data storage
    reg signed [DATA_W-1:0] real_buffer [0:N-1];
    reg signed [DATA_W-1:0] imag_buffer [0:N-1];

    // Internal signals
    reg [3:0] stage, butterfly;
    wire signed [COEFF_W-1:0] twiddle_real, twiddle_imag;

    // Instantiate Twiddle ROM
    twiddle_rom #(.N(N), .COEFF_W(COEFF_W)) twiddle_rom_inst (
        .addr(butterfly),
        .mode(mode),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag)
    );

    // Instantiate Butterfly Unit
    wire signed [DATA_W+GAIN_W-1:0] real_out1, imag_out1, real_out2, imag_out2;
    butterfly_unit #(.DATA_W(DATA_W), .COEFF_W(COEFF_W), .GAIN_W(GAIN_W)) butterfly_unit_inst (
        .real_in1(real_buffer[butterfly]),
        .imag_in1(imag_buffer[butterfly]),
        .real_in2(real_buffer[butterfly + N/2]),
        .imag_in2(imag_buffer[butterfly + N/2]),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag),
        .real_out1(real_out1),
        .imag_out1(imag_out1),
        .real_out2(real_out2),
        .imag_out2(imag_out2)
    );

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            done <= 0;
        end else begin
            case (state)
                IDLE: begin
                    if (start) begin
                        state <= LOAD;
                    end
                end

                LOAD: begin
                    // Load input data into buffers
                    integer i;
                    for (i = 0; i < N; i = i + 1) begin
                        real_buffer[i] <= data_real_in[i];
                        imag_buffer[i] <= data_imag_in[i];
                    end
                    stage <= 0;
                    butterfly <= 0;
                    state <= COMPUTE;
                end

                COMPUTE: begin
                    // Perform butterfly operations
                    if (stage < $clog2(N)) begin
                        // Store results back into buffers
                        real_buffer[butterfly] <= real_out1;
                        imag_buffer[butterfly] <= imag_out1;
                        real_buffer[butterfly + N/2] <= real_out2;
                        imag_buffer[butterfly + N/2] <= imag_out2;

                        // Move to the next butterfly
                        if (butterfly < N/2 - 1) begin
                            butterfly <= butterfly + 1;
                        end else begin
                            butterfly <= 0;
                            stage <= stage + 1;
                        end
                    end else begin
                        state <= DONE;
                    end
                end

                DONE: begin
                    // Output the results
                    integer j;
                    for (j = 0; j < N; j = j + 1) begin
                        data_real_out[j] <= real_buffer[j];
                        data_imag_out[j] <= imag_buffer[j];
                    end
                    done <= 1;
                    state <= IDLE;
                end
            endcase
        end
    end
endmodule
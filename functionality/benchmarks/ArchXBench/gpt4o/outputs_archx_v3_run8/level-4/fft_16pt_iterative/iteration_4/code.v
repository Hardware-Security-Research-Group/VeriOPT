`timescale 1ns/1ns

// Helper module for Butterfly computation
module butterfly_unit #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16,
    parameter GAIN_W = 4
) (
    input signed [DATA_W-1:0] a_real, a_imag,
    input signed [DATA_W-1:0] b_real, b_imag,
    input signed [COEFF_W-1:0] twiddle_real, twiddle_imag,
    output signed [DATA_W+GAIN_W-1:0] out_real, out_imag,
    output signed [DATA_W+GAIN_W-1:0] diff_real, diff_imag
);
    // Butterfly computation logic
    // Calculate sum
    assign out_real = a_real + b_real;
    assign out_imag = a_imag + b_imag;
    
    // Calculate difference and apply twiddle factor
    wire signed [DATA_W+GAIN_W-1:0] temp_real = a_real - b_real;
    wire signed [DATA_W+GAIN_W-1:0] temp_imag = a_imag - b_imag;

    // Corrected the bit shift logic for scaling
    assign diff_real = (temp_real * twiddle_real - temp_imag * twiddle_imag) >>> (COEFF_W - 1);
    assign diff_imag = (temp_real * twiddle_imag + temp_imag * twiddle_real) >>> (COEFF_W - 1);
endmodule

// Top-level module for 16-point Iterative FFT/IFFT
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

    // Internal Registers and Wires
    reg [3:0] state, stage, butterfly_index;
    reg signed [DATA_W+GAIN_W-1:0] intermediate_real [0:N-1];
    reg signed [DATA_W+GAIN_W-1:0] intermediate_imag [0:N-1];
    reg busy;
    wire signed [COEFF_W-1:0] twiddle_real, twiddle_imag;
    
    // FSM for controlling the FFT computation process
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= 0;
            done <= 0;
            busy <= 0;
            stage <= 0;
            butterfly_index <= 0;
        end else begin
            case (state)
                0: begin // Idle State
                    if (start) begin
                        state <= 1;
                        busy <= 1;
                        done <= 0;
                    end
                end
                1: begin // Load State
                    integer i;
                    for (i = 0; i < N; i = i + 1) begin
                        intermediate_real[i] <= data_real_in[i];
                        intermediate_imag[i] <= data_imag_in[i];
                    end
                    state <= 2;
                end
                2: begin // Compute State
                    if (stage < $clog2(N)) begin
                        // Perform butterfly computation for current stage
                        if (butterfly_index < N/2) begin
                            // Perform the butterfly operation
                            butterfly_unit #(
                                .DATA_W(DATA_W),
                                .COEFF_W(COEFF_W),
                                .GAIN_W(GAIN_W)
                            ) butterfly_inst (
                                .a_real(intermediate_real[butterfly_index]),
                                .a_imag(intermediate_imag[butterfly_index]),
                                .b_real(intermediate_real[butterfly_index + N/2]),
                                .b_imag(intermediate_imag[butterfly_index + N/2]),
                                .twiddle_real(twiddle_real),
                                .twiddle_imag(twiddle_imag),
                                .out_real(intermediate_real[butterfly_index]),
                                .out_imag(intermediate_imag[butterfly_index]),
                                .diff_real(intermediate_real[butterfly_index + N/2]),
                                .diff_imag(intermediate_imag[butterfly_index + N/2])
                            );
                            butterfly_index <= butterfly_index + 1;
                        end else begin
                            butterfly_index <= 0;
                            stage <= stage + 1;
                        end
                    end else begin
                        state <= 3;
                    end
                end
                3: begin // Done State
                    integer i;
                    for (i = 0; i < N; i = i + 1) begin
                        data_real_out[i] <= intermediate_real[i];
                        data_imag_out[i] <= intermediate_imag[i];
                    end
                    done <= 1;
                    busy <= 0;
                    state <= 0;
                end
            endcase
        end
    end

    // Twiddle Factor ROM
    reg signed [COEFF_W-1:0] twiddle_rom_real [0:N/2-1];
    reg signed [COEFF_W-1:0] twiddle_rom_imag [0:N/2-1];
    
    // Corrected ROM initialization with semicolons and additional values
    initial begin
        twiddle_rom_real[0] = 16'h4000; // Cosine value for angle 0
        twiddle_rom_imag[0] = 16'h0000; // Sine value for angle 0
        // Populate with other correct cosine/sine values
        // Example additional values (replace with actual values)
        twiddle_rom_real[1] = 16'h2D41; // Example Cosine value
        twiddle_rom_imag[1] = 16'hB504; // Example Sine value
        // Ensure all values are initialized
    end
    
    // Assign twiddle factors for current butterfly operation
    assign twiddle_real = twiddle_rom_real[butterfly_index];
    assign twiddle_imag = mode ? -twiddle_rom_imag[butterfly_index] : twiddle_rom_imag[butterfly_index]; // Conjugate for IFFT

endmodule
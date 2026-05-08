`timescale 1ns/1ns

// Define the Butterfly Unit as a separate module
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
    output signed [DATA_W-1:0] out1_real,
    output signed [DATA_W-1:0] out1_imag,
    output signed [DATA_W-1:0] out2_real,
    output signed [DATA_W-1:0] out2_imag
);
    // Butterfly computation
    wire signed [2*DATA_W-1:0] mult1_real, mult1_imag;
    
    // Compute the multiplication with the twiddle factor
    assign mult1_real = b_real * twiddle_real - b_imag * twiddle_imag;
    assign mult1_imag = b_real * twiddle_imag + b_imag * twiddle_real;
    
    // Sum/Difference
    assign out1_real = a_real + (mult1_real >>> (COEFF_W - DATA_W));
    assign out1_imag = a_imag + (mult1_imag >>> (COEFF_W - DATA_W));
    assign out2_real = a_real - (mult1_real >>> (COEFF_W - DATA_W));
    assign out2_imag = a_imag - (mult1_imag >>> (COEFF_W - DATA_W));
endmodule

// Define the Twiddle ROM as a separate module
module twiddle_rom #(
    parameter COEFF_W = 16,
    parameter N = 16
)(
    input [3:0] addr,
    input mode, // 0: FFT, 1: IFFT
    output reg signed [COEFF_W-1:0] twiddle_real,
    output reg signed [COEFF_W-1:0] twiddle_imag
);
    // Pre-computed twiddle factors
    reg signed [COEFF_W-1:0] twiddles_real [0:N/2-1];
    reg signed [COEFF_W-1:0] twiddles_imag [0:N/2-1];
    
    initial begin
        // Initialize twiddle factor ROM with precomputed values
        // Example values for 16-point FFT/IFFT
        twiddles_real[0] = 16'h7FFF; twiddles_imag[0] = 16'h0000;
        twiddles_real[1] = 16'h7642; twiddles_imag[1] = 16'hCF04;
        twiddles_real[2] = 16'h5A82; twiddles_imag[2] = 16'hA57E;
        twiddles_real[3] = 16'h30FB; twiddles_imag[3] = 16'h89BE;
        twiddles_real[4] = 16'h0000; twiddles_imag[4] = 16'h8000;
        twiddles_real[5] = 16'hCF04; twiddles_imag[5] = 16'h89BE;
        twiddles_real[6] = 16'hA57E; twiddles_imag[6] = 16'hA57E;
        twiddles_real[7] = 16'h89BE; twiddles_imag[7] = 16'hCF04;
    end

    always @(*) begin
        if (mode == 0) begin
            // FFT mode
            twiddle_real = twiddles_real[addr];
            twiddle_imag = twiddles_imag[addr];
        end else begin
            // IFFT mode (conjugated)
            twiddle_real = twiddles_real[addr];
            twiddle_imag = -twiddles_imag[addr];
        end
    end
endmodule

// Main FFT/IFFT module
// Fix: Changed module name from fft16_iterative to ifft16_iterative to match the testbench
module ifft16_iterative #(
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
    // State Definitions
    typedef enum reg [2:0] {IDLE, LOAD, COMPUTE, WAIT, OUTPUT} state_t;
    state_t state;

    // Registers for stage and butterfly counters
    reg [3:0] stage_counter;
    reg [3:0] butterfly_counter;
    
    // Buffers for input/output data
    reg signed [DATA_W-1:0] buf_real [0:N-1];
    reg signed [DATA_W-1:0] buf_imag [0:N-1];
    
    // Twiddle factor wires
    wire signed [COEFF_W-1:0] twiddle_real, twiddle_imag;
    
    // Temporary wires for butterfly output
    wire signed [DATA_W-1:0] out1_real, out1_imag, out2_real, out2_imag;

    // Instantiate Twiddle ROM
    twiddle_rom #(.COEFF_W(COEFF_W), .N(N)) twiddle_rom_inst (
        .addr(butterfly_counter),
        .mode(mode),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag)
    );

    // Instantiate Butterfly Unit
    butterfly_unit #(.DATA_W(DATA_W), .COEFF_W(COEFF_W)) butterfly_unit_inst (
        .a_real(buf_real[butterfly_counter]),
        .a_imag(buf_imag[butterfly_counter]),
        .b_real(buf_real[butterfly_counter + N/2]),
        .b_imag(buf_imag[butterfly_counter + N/2]),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag),
        .out1_real(out1_real),
        .out1_imag(out1_imag),
        .out2_real(out2_real),
        .out2_imag(out2_imag)
    );

    // State Machine and Control Logic
    integer i; // Iterator for loops
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset state
            state <= IDLE;
            done <= 0;
            stage_counter <= 0;
            butterfly_counter <= 0;
        end else begin
            case (state)
                IDLE: begin
                    if (start) begin
                        state <= LOAD;
                        done <= 0;
                    end
                end
                LOAD: begin
                    // Fix: Use loop for element-wise assignment to handle buffers
                    for (i = 0; i < N; i = i + 1) begin
                        buf_real[i] <= data_real_in[i];
                        buf_imag[i] <= data_imag_in[i];
                    end
                    state <= COMPUTE;
                end
                COMPUTE: begin
                    // Perform butterfly computation for each stage
                    if (butterfly_counter < N/2) begin
                        // Store the results back into the buffer
                        buf_real[butterfly_counter] <= out1_real;
                        buf_imag[butterfly_counter] <= out1_imag;
                        buf_real[butterfly_counter + N/2] <= out2_real;
                        buf_imag[butterfly_counter + N/2] <= out2_imag;
                        butterfly_counter <= butterfly_counter + 1;
                    end else begin
                        butterfly_counter <= 0;
                        if (stage_counter < $clog2(N) - 1) begin
                            stage_counter <= stage_counter + 1;
                        end else begin
                            state <= WAIT;
                        end
                    end
                end
                WAIT: begin
                    // Wait state for synchronization (if needed)
                    state <= OUTPUT;
                end
                OUTPUT: begin
                    // Output the final results
                    // Fix: Use loop for element-wise assignment to handle outputs
                    for (i = 0; i < N; i = i + 1) begin
                        if (mode == 1) begin
                            data_real_out[i] <= buf_real[i] >>> GAIN_W;
                            data_imag_out[i] <= buf_imag[i] >>> GAIN_W;
                        end else begin
                            data_real_out[i] <= buf_real[i];
                            data_imag_out[i] <= buf_imag[i];
                        end
                    end
                    done <= 1;
                    state <= IDLE;
                end
            endcase
        end
    end
endmodule
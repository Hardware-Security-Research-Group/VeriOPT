`timescale 1ns / 1ps

// Corrected Module Name: ifft16_iterative
module ifft16_iterative #(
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
    typedef enum logic [1:0] {
        IDLE = 2'b00,
        LOAD = 2'b01,
        PROCESS = 2'b10,
        DONE = 2'b11
    } state_t;

    state_t state, next_state;

    // Stage and butterfly counters
    reg [3:0] stage; // log2(N) = 4 stages for N = 16
    reg [3:0] butterfly_count;

    // Buffers for data processing
    reg signed [DATA_W+GAIN_W-1:0] data_real_buffer [0:N-1];
    reg signed [DATA_W+GAIN_W-1:0] data_imag_buffer [0:N-1];

    // Twiddle factor ROM
    reg signed [COEFF_W-1:0] twiddle_real_rom [0:N/2-1];
    reg signed [COEFF_W-1:0] twiddle_imag_rom [0:N/2-1];
    reg signed [COEFF_W-1:0] twiddle_factor_real, twiddle_factor_imag;

    initial begin
        // Initialize twiddle factors (example values, real ones should be calculated)
        twiddle_real_rom[0] = 16'b0000000000000001;
        twiddle_real_rom[1] = 16'b0000000000000000;
        twiddle_real_rom[2] = 16'b1111111111111111;
        twiddle_real_rom[3] = 16'b1111111111111110;

        twiddle_imag_rom[0] = 16'b0000000000000000;
        twiddle_imag_rom[1] = 16'b1111111111111111;
        twiddle_imag_rom[2] = 16'b1111111111111110;
        twiddle_imag_rom[3] = 16'b0000000000000001;
    end

    // State machine for control
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            stage <= 0;
            butterfly_count <= 0;
            done <= 0;
        end else begin
            state <= next_state;
        end
    end

    // Next state logic and operations
    always @(*) begin
        next_state = state;
        case (state)
            IDLE: begin
                if (start) begin
                    next_state = LOAD;
                end
            end
            LOAD: begin
                // Load input data into buffers
                integer i;
                for (i = 0; i < N; i = i + 1) begin
                    data_real_buffer[i] = data_real_in[i];
                    data_imag_buffer[i] = data_imag_in[i];
                end
                next_state = PROCESS;
            end
            PROCESS: begin
                // Perform butterfly operations
                twiddle_factor_real = twiddle_real_rom[butterfly_count];
                // Fix: Use conjugated twiddle factor for IFFT
                twiddle_factor_imag = mode ? -twiddle_imag_rom[butterfly_count] : twiddle_imag_rom[butterfly_count];

                // Simple Butterfly Example (Note: This needs further expansion for a full butterfly)
                data_real_buffer[butterfly_count] <= data_real_buffer[butterfly_count] + twiddle_factor_real;
                data_imag_buffer[butterfly_count] <= data_imag_buffer[butterfly_count] + twiddle_factor_imag;

                // Update counters
                butterfly_count <= butterfly_count + 1;
                if (butterfly_count == N/2 - 1) begin
                    butterfly_count <= 0;
                    stage <= stage + 1;
                    if (stage == 3) begin // For 16-point FFT, log2(16) = 4 stages
                        next_state = DONE;
                    end
                end
            end
            DONE: begin
                // Assign outputs
                integer j;
                for (j = 0; j < N; j = j + 1) begin
                    data_real_out[j] <= data_real_buffer[j];
                    data_imag_out[j] <= data_imag_buffer[j];
                end
                done <= 1;
                next_state = IDLE;
            end
        endcase
    end

endmodule
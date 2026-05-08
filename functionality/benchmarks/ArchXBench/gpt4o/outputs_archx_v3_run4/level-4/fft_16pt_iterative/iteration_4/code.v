`timescale 1ns/1ns

// Twiddle ROM module to hold twiddle factors
module twiddle_rom #(parameter COEFF_W = 16, parameter N = 16) (
    input [3:0] index, // log2(N) bits for indexing
    input mode, // 0 for FFT, 1 for IFFT
    output reg signed [COEFF_W-1:0] twiddle_real,
    output reg signed [COEFF_W-1:0] twiddle_imag
);
    // Twiddle factor memory (example values, actual values depend on FFT/IFFT needs)
    reg signed [COEFF_W-1:0] twiddle_mem_real [0:N/2-1];
    reg signed [COEFF_W-1:0] twiddle_mem_imag [0:N/2-1];

    initial begin
        // Initialize twiddle factors for FFT
        twiddle_mem_real[0] = 16'd32767; twiddle_mem_imag[0] = 16'd0;
        twiddle_mem_real[1] = 16'd23170; twiddle_mem_imag[1] = -16'd23170;
        // ... (initialize all necessary twiddle factors up to N/2)
    end

    always @(*) begin
        if (mode == 0) begin
            // FFT mode: use stored twiddle factors
            twiddle_real = twiddle_mem_real[index];
            twiddle_imag = twiddle_mem_imag[index];
        end else begin
            // IFFT mode: use conjugated twiddle factors
            twiddle_real = twiddle_mem_real[index];
            twiddle_imag = -twiddle_mem_imag[index];
        end
    end
endmodule

// Butterfly unit to perform the butterfly operation
module butterfly_unit #(parameter DATA_W = 12, parameter COEFF_W = 16, parameter GAIN_W = 4) (
    input signed [DATA_W-1:0] real_in1,
    input signed [DATA_W-1:0] imag_in1,
    input signed [DATA_W-1:0] real_in2,
    input signed [DATA_W-1:0] imag_in2,
    input signed [COEFF_W-1:0] twiddle_real,
    input signed [COEFF_W-1:0] twiddle_imag,
    output reg signed [DATA_W+GAIN_W-1:0] real_out1,
    output reg signed [DATA_W+GAIN_W-1:0] imag_out1,
    output reg signed [DATA_W+GAIN_W-1:0] real_out2,
    output reg signed [DATA_W+GAIN_W-1:0] imag_out2
);
    always @(*) begin
        // Perform butterfly calculation
        real_out1 = real_in1 + real_in2;
        imag_out1 = imag_in1 + imag_in2;
        // Apply twiddle factor rotation
        real_out2 = real_in1 - real_in2;
        imag_out2 = imag_in1 - imag_in2;

        // Twiddle factor multiplication (simplified for demonstration)
        real_out2 = real_out2 * twiddle_real - imag_out2 * twiddle_imag;
        imag_out2 = real_out2 * twiddle_imag + imag_out2 * twiddle_real;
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

    // State machine states
    typedef enum reg [1:0] {IDLE, LOAD, COMPUTE, DONE} state_t;
    reg state_t state;

    // Stage and butterfly counters
    reg [3:0] stage_counter;
    reg [3:0] butterfly_counter;

    // Twiddle factor index
    reg [3:0] twiddle_index;

    // Real and imaginary buffers
    reg signed [DATA_W-1:0] real_buffer [0:N-1];
    reg signed [DATA_W-1:0] imag_buffer [0:N-1];

    // Wires for butterfly inputs/outputs
    wire signed [DATA_W-1:0] input_real1, input_real2;
    wire signed [DATA_W-1:0] input_imag1, input_imag2;
    wire signed [DATA_W+GAIN_W-1:0] output_real1, output_real2;
    wire signed [DATA_W+GAIN_W-1:0] output_imag1, output_imag2;

    // Wires for twiddle factors
    wire signed [COEFF_W-1:0] twiddle_real, twiddle_imag;

    // Instantiate twiddle ROM
    twiddle_rom #(.COEFF_W(COEFF_W), .N(N)) twiddle_inst (
        .index(twiddle_index),
        .mode(mode),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag)
    );

    // Instantiate butterfly unit
    butterfly_unit #(.DATA_W(DATA_W), .COEFF_W(COEFF_W), .GAIN_W(GAIN_W)) butterfly_inst (
        .real_in1(input_real1),
        .imag_in1(input_imag1),
        .real_in2(input_real2),
        .imag_in2(input_imag2),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag),
        .real_out1(output_real1),
        .imag_out1(output_imag1),
        .real_out2(output_real2),
        .imag_out2(output_imag2)
    );

    // FSM: Implement state transitions and operations
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            done <= 0;
        end else begin
            case (state)
                IDLE: begin
                    if (start) begin
                        state <= LOAD;
                        stage_counter <= 0;
                        butterfly_counter <= 0;
                        done <= 0;
                    end
                end
                LOAD: begin
                    // Fix: Load inputs into buffers individually
                    integer i;
                    for (i = 0; i < N; i = i + 1) begin
                        real_buffer[i] <= data_real_in[i];
                        imag_buffer[i] <= data_imag_in[i];
                    end
                    state <= COMPUTE;
                end
                COMPUTE: begin
                    // Iterate over stages
                    if (stage_counter < $clog2(N)) begin
                        // Iterate over butterflies in current stage
                        if (butterfly_counter < N/2) begin
                            // Perform butterfly operation
                            twiddle_index <= butterfly_counter; // Simplified twiddle index logic
                            // Update buffers with butterfly outputs
                            real_buffer[2*butterfly_counter] <= output_real1;
                            imag_buffer[2*butterfly_counter] <= output_imag1;
                            real_buffer[2*butterfly_counter+1] <= output_real2;
                            imag_buffer[2*butterfly_counter+1] <= output_imag2;
                            butterfly_counter <= butterfly_counter + 1;
                        end else begin
                            // Move to next stage
                            butterfly_counter <= 0;
                            stage_counter <= stage_counter + 1;
                        end
                    end else begin
                        // All stages completed
                        state <= DONE;
                    end
                end
                DONE: begin
                    // Fix: Assign outputs individually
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
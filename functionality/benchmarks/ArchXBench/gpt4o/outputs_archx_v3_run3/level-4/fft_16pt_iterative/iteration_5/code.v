`timescale 1ns/1ps

// Helper module for butterfly operation
module butterfly_unit #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16,
    parameter GAIN_W = 4
)(
    input signed [DATA_W-1:0] a_real,
    input signed [DATA_W-1:0] a_imag,
    input signed [DATA_W-1:0] b_real,
    input signed [DATA_W-1:0] b_imag,
    input signed [COEFF_W-1:0] twiddle_real,
    input signed [COEFF_W-1:0] twiddle_imag,
    output signed [DATA_W+GAIN_W-1:0] out_a_real,
    output signed [DATA_W+GAIN_W-1:0] out_a_imag,
    output signed [DATA_W+GAIN_W-1:0] out_b_real,
    output signed [DATA_W+GAIN_W-1:0] out_b_imag
);
    // Butterfly computation logic
    wire signed [DATA_W+COEFF_W-1:0] mult_real_b_real = b_real * twiddle_real;
    wire signed [DATA_W+COEFF_W-1:0] mult_imag_b_imag = b_imag * twiddle_imag;
    wire signed [DATA_W+COEFF_W-1:0] mult_real_b_imag = b_imag * twiddle_real;
    wire signed [DATA_W+COEFF_W-1:0] mult_imag_b_real = b_real * twiddle_imag;

    assign out_a_real = a_real + (mult_real_b_real - mult_imag_b_imag) >>> GAIN_W;
    assign out_a_imag = a_imag + (mult_real_b_imag + mult_imag_b_real) >>> GAIN_W;
    assign out_b_real = a_real - (mult_real_b_real - mult_imag_b_imag) >>> GAIN_W;
    assign out_b_imag = a_imag - (mult_real_b_imag + mult_imag_b_real) >>> GAIN_W;
endmodule

// Main FFT/IFFT module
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

    // FSM State Definition
    typedef enum reg [2:0] {IDLE, LOAD, PROCESS, OUTPUT, DONE} state_t;
    state_t state, next_state;

    // Registers and wires for control logic
    reg [3:0] stage_count; // To track current stage
    reg [3:0] butterfly_count; // To track current butterfly in stage
    reg signed [DATA_W+GAIN_W-1:0] data_real [0:N-1];
    reg signed [DATA_W+GAIN_W-1:0] data_imag [0:N-1];

    // Twiddle factor ROM
    reg signed [COEFF_W-1:0] twiddle_real [0:N/2-1];
    reg signed [COEFF_W-1:0] twiddle_imag [0:N/2-1];

    // Wires for butterfly inputs and outputs
    wire signed [DATA_W+GAIN_W-1:0] out_a_real, out_a_imag, out_b_real, out_b_imag;

    // Instantiate the butterfly unit
    butterfly_unit #(
        .DATA_W(DATA_W),
        .COEFF_W(COEFF_W),
        .GAIN_W(GAIN_W)
    ) butterfly (
        .a_real(data_real[butterfly_count]),
        .a_imag(data_imag[butterfly_count]),
        .b_real(data_real[butterfly_count + N/2]),
        .b_imag(data_imag[butterfly_count + N/2]),
        .twiddle_real(twiddle_real[butterfly_count]),
        .twiddle_imag(twiddle_imag[butterfly_count]),
        .out_a_real(out_a_real),
        .out_a_imag(out_a_imag),
        .out_b_real(out_b_real),
        .out_b_imag(out_b_imag)
    );

    // State transition logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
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
                if (start) next_state = LOAD;
            end
            LOAD: begin
                // Load data into processing arrays
                if (butterfly_count < N) begin
                    data_real[butterfly_count] = data_real_in[butterfly_count];
                    data_imag[butterfly_count] = data_imag_in[butterfly_count];
                end else begin
                    next_state = PROCESS;
                end
            end
            PROCESS: begin
                // Iterate over stages and butterflies
                if (stage_count < 4) begin
                    if (butterfly_count < N/2) begin
                        // Perform butterfly operation
                        data_real[butterfly_count] <= out_a_real;
                        data_imag[butterfly_count] <= out_a_imag;
                        data_real[butterfly_count + N/2] <= out_b_real;
                        data_imag[butterfly_count + N/2] <= out_b_imag;
                        butterfly_count <= butterfly_count + 1;
                    end else begin
                        butterfly_count <= 0;
                        stage_count <= stage_count + 1;
                    end
                end else begin
                    next_state = OUTPUT;
                end
            end
            OUTPUT: begin
                // Transfer the final data to outputs
                if (butterfly_count < N) begin
                    data_real_out[butterfly_count] <= data_real[butterfly_count];
                    data_imag_out[butterfly_count] <= data_imag[butterfly_count];
                    butterfly_count <= butterfly_count + 1;
                end else begin
                    next_state = DONE;
                end
            end
            DONE: begin
                done <= 1;
                next_state = IDLE;
            end
        endcase
    end

    // Initialize twiddle factors for FFT/IFFT
    initial begin
        // Fix: Ensure all twiddle factors are initialized
        // Full initialization example for illustration purposes
        twiddle_real[0] = 16'sd32767;  // Example twiddle factors
        twiddle_imag[0] = mode ? -16'sd0 : 16'sd0;
        twiddle_real[1] = 16'sd23170;
        twiddle_imag[1] = mode ? -16'sd23170 : 16'sd23170;
        twiddle_real[2] = 16'sd0;
        twiddle_imag[2] = mode ? -16'sd32767 : 16'sd32767;
        twiddle_real[3] = -16'sd23170;
        twiddle_imag[3] = mode ? -16'sd23170 : 16'sd23170;
        twiddle_real[4] = -16'sd32767;
        twiddle_imag[4] = mode ? -16'sd0 : 16'sd0;
        twiddle_real[5] = -16'sd23170;
        twiddle_imag[5] = mode ? 16'sd23170 : -16'sd23170;
        twiddle_real[6] = 16'sd0;
        twiddle_imag[6] = mode ? 16'sd32767 : -16'sd32767;
        twiddle_real[7] = 16'sd23170;
        twiddle_imag[7] = mode ? 16'sd23170 : -16'sd23170;
    end
endmodule
`timescale 1ns/1ns

// Butterfly Computation Unit
module butterfly_unit #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16
) (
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
    // Compute butterfly operation: (a + b*twiddle) and (a - b*twiddle)
    wire signed [DATA_W+COEFF_W-1:0] mult1_real, mult1_imag;

    assign mult1_real = b_real * twiddle_real - b_imag * twiddle_imag;
    assign mult1_imag = b_real * twiddle_imag + b_imag * twiddle_real;
    assign out1_real = a_real + (mult1_real >>> (COEFF_W - DATA_W)); // Scale back
    assign out1_imag = a_imag + (mult1_imag >>> (COEFF_W - DATA_W));
    assign out2_real = a_real - (mult1_real >>> (COEFF_W - DATA_W));
    assign out2_imag = a_imag - (mult1_imag >>> (COEFF_W - DATA_W));
endmodule

// FFT Module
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

    // State Definitions
    localparam IDLE = 0, LOAD = 1, COMPUTE = 2, OUTPUT = 3, DONE = 4;
    reg [2:0] state;

    // Registers for stage, butterfly index, and twiddle index
    reg [3:0] stage;
    reg [3:0] butterfly_index;
    reg [3:0] twiddle_index;

    // Registers for storing intermediate data
    reg signed [DATA_W-1:0] data_real [0:N-1];
    reg signed [DATA_W-1:0] data_imag [0:N-1];

    // Twiddle Factor ROM (precomputed values)
    reg signed [COEFF_W-1:0] twiddle_real [0:N/2-1];
    reg signed [COEFF_W-1:0] twiddle_imag [0:N/2-1];

    initial begin
        // Initialize twiddle factors here (example values, to be calculated)
        twiddle_real[0] = 16'h8000; // cos(0)
        twiddle_imag[0] = 16'h0000; // sin(0)
        // Further initialization for other twiddle factors
    end

    // FSM and Control Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            done <= 0;
            stage <= 0;
            butterfly_index <= 0;
            twiddle_index <= 0; // Ensure twiddle index is reset
        end else begin
            case (state)
                IDLE: begin
                    if (start) begin
                        state <= LOAD;
                        stage <= 0;
                        butterfly_index <= 0;
                        twiddle_index <= 0; // Reset twiddle index at start
                    end
                end
                LOAD: begin
                    // Load input data into internal registers
                    integer i;
                    for (i = 0; i < N; i = i + 1) begin
                        data_real[i] <= data_real_in[i];
                        data_imag[i] <= data_imag_in[i];
                    end
                    state <= COMPUTE;
                end
                COMPUTE: begin
                    // Perform butterfly computations for each stage
                    if (butterfly_index < N/2) begin
                        // Instantiate butterfly unit
                        butterfly_unit #(.DATA_W(DATA_W), .COEFF_W(COEFF_W)) butterfly (
                            .a_real(data_real[butterfly_index]),
                            .a_imag(data_imag[butterfly_index]),
                            .b_real(data_real[butterfly_index + N/2]),
                            .b_imag(data_imag[butterfly_index + N/2]),
                            .twiddle_real(twiddle_real[twiddle_index]),
                            .twiddle_imag(twiddle_imag[twiddle_index]),
                            .out1_real(data_real[butterfly_index]),
                            .out1_imag(data_imag[butterfly_index]),
                            .out2_real(data_real[butterfly_index + N/2]),
                            .out2_imag(data_imag[butterfly_index + N/2])
                        );
                        // Increment butterfly index and twiddle index
                        butterfly_index <= butterfly_index + 1;
                        twiddle_index <= twiddle_index + 1; // Ensure correct twiddle index usage
                    end else begin
                        butterfly_index <= 0;
                        twiddle_index <= 0; // Reset after each stage
                        stage <= stage + 1;
                        if (stage == $clog2(N)) begin
                            stage <= 0; // Reset stage for next input set
                            state <= OUTPUT;
                        end
                    end
                end
                OUTPUT: begin
                    // Output the final results
                    integer i;
                    for (i = 0; i < N; i = i + 1) begin
                        data_real_out[i] <= {data_real[i], {GAIN_W{1'b0}}}; // Scaling added
                        data_imag_out[i] <= {data_imag[i], {GAIN_W{1'b0}}}; // Scaling added
                    end
                    state <= DONE;
                end
                DONE: begin
                    done <= 1;
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule
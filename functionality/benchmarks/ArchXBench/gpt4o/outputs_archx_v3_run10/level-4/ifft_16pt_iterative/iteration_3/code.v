`timescale 1ns/1ns

// Helper Module: Butterfly Unit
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
    input mode, // 0: FFT, 1: IFFT
    output signed [DATA_W-1:0] out1_real,
    output signed [DATA_W-1:0] out1_imag,
    output signed [DATA_W-1:0] out2_real,
    output signed [DATA_W-1:0] out2_imag
);
    // Complex multiplication for FFT/IFFT
    wire signed [DATA_W+COEFF_W-1:0] mult_real, mult_imag;
    wire signed [DATA_W+COEFF_W-1:0] temp1_real, temp1_imag, temp2_real, temp2_imag;

    // FIX: Correct the multiplier logic for butterfly unit
    assign mult_real = b_real * twiddle_real - (mode ? -1 : 1) * (b_imag * twiddle_imag);
    assign mult_imag = b_real * twiddle_imag + (mode ? -1 : 1) * (b_imag * twiddle_real);

    // Sum and difference computation
    assign temp1_real = a_real + (mult_real >>> (COEFF_W - DATA_W));
    assign temp1_imag = a_imag + (mult_imag >>> (COEFF_W - DATA_W));
    
    assign temp2_real = a_real - (mult_real >>> (COEFF_W - DATA_W));
    assign temp2_imag = a_imag - (mult_imag >>> (COEFF_W - DATA_W));

    // Assign outputs from butterfly unit
    assign out1_real = temp1_real[DATA_W-1:0];
    assign out1_imag = temp1_imag[DATA_W-1:0];
    
    assign out2_real = temp2_real[DATA_W-1:0];
    assign out2_imag = temp2_imag[DATA_W-1:0];
endmodule

// Main Module: fft16_iterative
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

    // Parameters and Local Parameters
    localparam LOG2_N = 4; // log2(N)
    reg [LOG2_N-1:0] stage;
    reg [LOG2_N-1:0] butterfly_index;

    // Data and Twiddle Factor Registers
    reg signed [DATA_W-1:0] data_real [0:N-1];
    reg signed [DATA_W-1:0] data_imag [0:N-1];
    reg signed [COEFF_W-1:0] twiddle_real [0:N/2-1];
    reg signed [COEFF_W-1:0] twiddle_imag [0:N/2-1];

    // State Machine for Iterative Control
    typedef enum reg [1:0] {
        IDLE = 2'd0,
        LOAD = 2'd1,
        COMPUTE = 2'd2,
        OUTPUT = 2'd3
    } state_t;
    state_t state;

    // Load Twiddle Factors (precomputed for simplicity)
    initial begin
        // Example: Fill twiddle_real and twiddle_imag with appropriate values
        twiddle_real[0] = 16'h4000; twiddle_imag[0] = 16'h0000; // Example values
        twiddle_real[1] = 16'h2D41; twiddle_imag[1] = 16'hD2BF;
        twiddle_real[2] = 16'h0000; twiddle_imag[2] = 16'hC000;
        twiddle_real[3] = 16'hD2BF; twiddle_imag[3] = 16'hD2BF;
        twiddle_real[4] = 16'hC000; twiddle_imag[4] = 16'h0000;
        twiddle_real[5] = 16'hD2BF; twiddle_imag[5] = 16'h2D41;
        twiddle_real[6] = 16'h0000; twiddle_imag[6] = 16'h4000;
        twiddle_real[7] = 16'h2D41; twiddle_imag[7] = 16'h2D41;
    end

    // Main FSM Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset Logic
            state <= IDLE;
            done <= 0;
            stage <= 0;
            butterfly_index <= 0;
        end else begin
            case (state)
                IDLE: begin
                    if (start) begin
                        state <= LOAD;
                    end
                end
                LOAD: begin
                    // Load Input Data
                    integer i;
                    for (i = 0; i < N; i = i + 1) begin
                        data_real[i] <= data_real_in[i];
                        data_imag[i] <= data_imag_in[i];
                    end
                    state <= COMPUTE;
                end
                COMPUTE: begin
                    // Perform Butterfly Computation
                    if (butterfly_index < N/2) begin
                        // FIX: Ensure correct instantiation of Butterfly Unit
                        butterfly_unit #(.DATA_W(DATA_W), .COEFF_W(COEFF_W)) butterfly_inst (
                            .a_real(data_real[butterfly_index]),
                            .a_imag(data_imag[butterfly_index]),
                            .b_real(data_real[butterfly_index + N/2]),
                            .b_imag(data_imag[butterfly_index + N/2]),
                            .twiddle_real(twiddle_real[butterfly_index]),
                            .twiddle_imag(twiddle_imag[butterfly_index]),
                            .mode(mode),
                            .out1_real(data_real[butterfly_index]),
                            .out1_imag(data_imag[butterfly_index]),
                            .out2_real(data_real[butterfly_index + N/2]),
                            .out2_imag(data_imag[butterfly_index + N/2])
                        ); // Ensure semicolon at the end of instantiation
                        butterfly_index <= butterfly_index + 1;
                    end else begin
                        butterfly_index <= 0;
                        if (stage < LOG2_N - 1) begin
                            stage <= stage + 1;
                        end else begin
                            state <= OUTPUT;
                        end
                    end
                end
                OUTPUT: begin
                    // Write Results to Outputs
                    integer j;
                    for (j = 0; j < N; j = j + 1) begin
                        data_real_out[j] <= {data_real[j], {GAIN_W{1'b0}}}; // Scaled
                        data_imag_out[j] <= {data_imag[j], {GAIN_W{1'b0}}}; // Scaled
                    end
                    done <= 1;
                    state <= IDLE;
                end
            endcase
        end
    end
endmodule
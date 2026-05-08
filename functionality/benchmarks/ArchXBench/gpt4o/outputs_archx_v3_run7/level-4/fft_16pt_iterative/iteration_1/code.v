`timescale 1ns/1ns

// Butterfly Unit Submodule
module butterfly_unit #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16,
    parameter GAIN_W = 4
)(
    input signed [DATA_W-1:0] in_real1,
    input signed [DATA_W-1:0] in_imag1,
    input signed [DATA_W-1:0] in_real2,
    input signed [DATA_W-1:0] in_imag2,
    input signed [COEFF_W-1:0] twiddle_real,
    input signed [COEFF_W-1:0] twiddle_imag,
    output signed [DATA_W+GAIN_W-1:0] out_real1,
    output signed [DATA_W+GAIN_W-1:0] out_imag1,
    output signed [DATA_W+GAIN_W-1:0] out_real2,
    output signed [DATA_W+GAIN_W-1:0] out_imag2
);
    // Complex multiplication and addition/subtraction for butterfly operation
    wire signed [DATA_W+COEFF_W-1:0] temp_real_mult;
    wire signed [DATA_W+COEFF_W-1:0] temp_imag_mult;
    
    assign temp_real_mult = in_real2 * twiddle_real - in_imag2 * twiddle_imag;
    assign temp_imag_mult = in_real2 * twiddle_imag + in_imag2 * twiddle_real;
    
    assign out_real1 = in_real1 + (temp_real_mult >>> (COEFF_W - DATA_W));
    assign out_imag1 = in_imag1 + (temp_imag_mult >>> (COEFF_W - DATA_W));
    assign out_real2 = in_real1 - (temp_real_mult >>> (COEFF_W - DATA_W));
    assign out_imag2 = in_imag1 - (temp_imag_mult >>> (COEFF_W - DATA_W));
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

    // Step 2: Internal Parameters and Signals
    localparam STAGES = 4;
    reg [STAGES-1:0] stage;
    reg [N/2-1:0] butterfly_counter;
    reg signed [DATA_W-1:0] reg_real [0:N-1];
    reg signed [DATA_W-1:0] reg_imag [0:N-1];
    reg signed [COEFF_W-1:0] twiddle_real [0:N/2-1];
    reg signed [COEFF_W-1:0] twiddle_imag [0:N/2-1];
    reg [1:0] state;
    
    // Step 3: Initialize Twiddle Factors with actual precomputed values
    initial begin
        integer i;
        // Example initialization with precomputed values for demo; replace with actual values
        twiddle_real[0] = 16'h4000; // Example value for cos(0)
        twiddle_imag[0] = 16'h0000; // Example value for sin(0)
        twiddle_real[1] = 16'h2D41; // Example value for cos(π/4)
        twiddle_imag[1] = mode ? -16'h2D41 : 16'h2D41; // Example value for sin(π/4)
        twiddle_real[2] = 16'h0000; // Example value for cos(π/2)
        twiddle_imag[2] = mode ? -16'h4000 : 16'h4000; // Example value for sin(π/2)
        twiddle_real[3] = 16'hD2BF; // Example value for cos(3π/4)
        twiddle_imag[3] = mode ? -16'h2D41 : 16'h2D41; // Example value for sin(3π/4)
        // Continue for all N/2 twiddle factors
    end

    // Step 4: Butterfly Unit Instantiation
    wire signed [DATA_W+GAIN_W-1:0] bf_out_real1, bf_out_imag1, bf_out_real2, bf_out_imag2;
    butterfly_unit #(
        .DATA_W(DATA_W),
        .COEFF_W(COEFF_W),
        .GAIN_W(GAIN_W)
    ) butterfly (
        .in_real1(reg_real[2*butterfly_counter]),
        .in_imag1(reg_imag[2*butterfly_counter]),
        .in_real2(reg_real[2*butterfly_counter+1]),
        .in_imag2(reg_imag[2*butterfly_counter+1]),
        .twiddle_real(twiddle_real[butterfly_counter]),
        .twiddle_imag(twiddle_imag[butterfly_counter]),
        .out_real1(bf_out_real1),
        .out_imag1(bf_out_imag1),
        .out_real2(bf_out_real2),
        .out_imag2(bf_out_imag2)
    );

    // Step 5: Control FSM Design
    localparam IDLE = 0, LOAD = 1, COMPUTE = 2, SCALE = 3, DONE = 4;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            stage <= 0;
            butterfly_counter <= 0;
            done <= 0;
        end else begin
            case (state)
                IDLE: begin
                    if (start) state <= LOAD;
                end
                LOAD: begin
                    // Load input data into registers
                    integer i;
                    for (i = 0; i < N; i = i + 1) begin
                        reg_real[i] <= data_real_in[i];
                        reg_imag[i] <= data_imag_in[i];
                    end
                    state <= COMPUTE;
                end
                COMPUTE: begin
                    // Step 6: Iterative Computation Logic
                    if (butterfly_counter < N/2) begin
                        // Assign butterfly outputs to intermediate registers
                        reg_real[2*butterfly_counter] <= bf_out_real1;
                        reg_imag[2*butterfly_counter] <= bf_out_imag1;
                        reg_real[2*butterfly_counter+1] <= bf_out_real2;
                        reg_imag[2*butterfly_counter+1] <= bf_out_imag2;
                        butterfly_counter <= butterfly_counter + 1;
                    end else begin
                        butterfly_counter <= 0;
                        if (stage < STAGES - 1) begin
                            stage <= stage + 1;
                        end else begin
                            state <= SCALE;
                        end
                    end
                end
                SCALE: begin
                    // Step 7: Output Scaling and Normalization
                    integer i;
                    for (i = 0; i < N; i = i + 1) begin
                        data_real_out[i] <= reg_real[i]; // Apply any necessary scaling
                        data_imag_out[i] <= reg_imag[i]; // Apply any necessary scaling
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

    // Step 9: Reset and Start Logic handled in FSM

endmodule
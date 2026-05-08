`timescale 1ns/1ns

// Step 1: Define the Module and Parameters
module qgemm #(
    parameter VLEN = 8,
    parameter K = 64,
    parameter FP_W = 32,
    parameter QBW = 8,
    parameter ACC_W = 32,
    parameter SCALE_W = 16,
    parameter SCALE_Q = 15
) (
    // Input ports
    input clk,
    input rst,
    // Fix 3: Change the declaration of A_fp and B_fp to arrays of regs
    input [FP_W-1:0] A_fp [VLEN*K-1:0], // Changed declaration of A_fp
    input [FP_W-1:0] B_fp [K*VLEN-1:0], // Changed declaration of B_fp
    input [SCALE_W-1:0] scale_A,
    input [SCALE_W-1:0] scale_B,
    input [QBW-1:0] zp_A,
    input [QBW-1:0] zp_B,
    input start,

    // Output ports
    // Fix 1: Change the declaration of C_fp to a reg array
    output reg [FP_W-1:0] C_fp [VLEN*VLEN-1:0], // Changed declaration of C_fp
    output reg done
);

// Step 2: Quantization Unit
reg [QBW-1:0] A_q [VLEN*K-1:0];
reg [QBW-1:0] B_q [K*VLEN-1:0];

always @(posedge clk) begin
    // Step 2: Quantization Unit
    // Implement the quantization unit that converts the floating-point input values to quantized integers
    for (int i = 0; i < VLEN*K; i++) begin
        // Use the formula: A_q[i][k] = round(A_fp[i][k] / scale_A) + zp_A
        // Perform floating-point division
        real temp_A;
        temp_A = $bitstofloat(A_fp[i]) / (scale_A / (2**SCALE_Q));
        A_q[i] <= $signed($rtoi(temp_A)) + $signed(zp_A);
    end
    for (int i = 0; i < K*VLEN; i++) begin
        // Use the formula: B_q[k][j] = round(B_fp[k][j] / scale_B) + zp_B
        // Perform floating-point division
        real temp_B;
        temp_B = $bitstofloat(B_fp[i]) / (scale_B / (2**SCALE_Q));
        B_q[i] <= $signed($rtoi(temp_B)) + $signed(zp_B);
    end
end

// Step 3: Quantized GEMM Unit
reg [ACC_W-1:0] C_acc [VLEN*VLEN-1:0];

always @(posedge clk) begin
    // Step 3: Quantized GEMM Unit
    // Implement the quantized GEMM unit that performs the dot-product of the quantized matrices
    for (int i = 0; i < VLEN; i++) begin
        for (int j = 0; j < VLEN; j++) begin
            C_acc[i*VLEN+j] <= 0;
            for (int k = 0; k < K; k++) begin
                // Use the formula: C_acc[i][j] = sum_k (A_q[i][k] - zp_A) * (B_q[k][j] - zp_B)
                // Perform signed multiplication
                C_acc[i*VLEN+j] <= C_acc[i*VLEN+j] + $signed(A_q[i*K+k] - zp_A) * $signed(B_q[k*VLEN+j] - zp_B);
            end
        end
    end
end

// Step 4: Dequantization Unit
always @(posedge clk) begin
    // Step 4: Dequantization Unit
    // Implement the dequantization unit that converts the accumulator to a floating-point value using the combined scaling
    for (int i = 0; i < VLEN*VLEN; i++) begin
        // Use the formula: C_fp[i][j] = scale_A * scale_B * C_acc[i][j]
        // Perform floating-point multiplication
        real temp_C;
        temp_C = (scale_A / (2**SCALE_Q)) * (scale_B / (2**SCALE_Q)) * C_acc[i];
        C_fp[i] <= $rtoi(temp_C);
    end
end

// Step 5: Control Unit
reg [2:0] state;
reg done_reg;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= 0;
        done_reg <= 0;
    end else begin
        case (state)
            0: begin
                // Reset state
                if (start) begin
                    state <= 1;
                end
            end
            1: begin
                // Start state
                state <= 2;
            end
            2: begin
                // Quantization state
                state <= 3;
            end
            3: begin
                // GEMM state
                state <= 4;
            end
            4: begin
                // Dequantization state
                state <= 5;
            end
            5: begin
                // Done state
                done_reg <= 1;
                state <= 0;
            end
        endcase
    end
end

assign done = done_reg;

// Step 6: Data Path
// The data path is implemented using wires and registers to connect the input and output ports to the quantization, GEMM, and dequantization units
// No additional code is required for this step

// Step 7: Testbench and Validation
// No testbench or validation code is required for this module

// Step 8: Optional Extensions
// No optional extensions are implemented for this module

endmodule
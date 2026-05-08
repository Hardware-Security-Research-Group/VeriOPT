`timescale 1ns/1ns

// Module for Quantized GEMM with Internal Quantization
module qgemm #(
    parameter VLEN = 8,
    parameter K = 64,
    parameter FP_W = 32,
    parameter QBW = 8,
    parameter ACC_W = 32,
    parameter SCALE_W = 16,
    parameter SCALE_Q = 15
)(
    input clk,                 // Clock signal
    input rst,                 // Synchronous reset
    input [VLEN*K*FP_W-1:0] A_fp,  // Flattened input matrix A (M×K), in FP32 format
    input [K*VLEN*FP_W-1:0] B_fp,  // Flattened input matrix B (K×N), in FP32 format
    input [SCALE_W-1:0] scale_A,   // Fixed-point scale for A (Q15)
    input [SCALE_W-1:0] scale_B,   // Fixed-point scale for B (Q15)
    input [QBW-1:0] zp_A,          // Zero-point for A
    input [QBW-1:0] zp_B,          // Zero-point for B
    input start,                   // Start signal
    output reg [VLEN*VLEN*FP_W-1:0] C_fp, // Output matrix C (M×N), dequantized back to FP32
    output reg done                // Done signal asserted when output is valid
);

    // Internal registers and wires
    reg [QBW-1:0] A_q[0:VLEN-1][0:K-1];  // Quantized matrix A
    reg [QBW-1:0] B_q[0:K-1][0:VLEN-1];  // Quantized matrix B
    reg [ACC_W-1:0] C_acc[0:VLEN-1][0:VLEN-1]; // Accumulator for C
    reg [ACC_W-1:0] temp_mult; // Temporary register for multiplication result
    reg [SCALE_W-1:0] combined_scale;    // Combined scale factor
    integer i, j, k;

    // Initialize matrices and accumulators
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all registers
            for (i = 0; i < VLEN; i = i + 1) begin
                for (k = 0; k < K; k = k + 1) begin
                    A_q[i][k] <= 0;
                end
            end
            for (k = 0; k < K; k = k + 1) begin
                for (j = 0; j < VLEN; j = j + 1) begin
                    B_q[k][j] <= 0;
                end
            end
            for (i = 0; i < VLEN; i = i + 1) begin
                for (j = 0; j < VLEN; j = j + 1) begin
                    C_acc[i][j] <= 0;
                end
            end
            done <= 0;
        end else if (start) begin
            // Step 2: Quantization Process
            for (i = 0; i < VLEN; i = i + 1) begin
                for (k = 0; k < K; k = k + 1) begin
                    // Fixed-point quantization operation
                    A_q[i][k] <= (A_fp[(i*K+k)*FP_W +: FP_W] * scale_A) >>> SCALE_Q + zp_A;
                end
            end
            for (k = 0; k < K; k = k + 1) begin
                for (j = 0; j < VLEN; j = j + 1) begin
                    // Fixed-point quantization operation
                    B_q[k][j] <= (B_fp[(k*VLEN+j)*FP_W +: FP_W] * scale_B) >>> SCALE_Q + zp_B;
                end
            end

            // Step 3: Integer GEMM Computation
            for (i = 0; i < VLEN; i = i + 1) begin
                for (j = 0; j < VLEN; j = j + 1) begin
                    C_acc[i][j] <= 0; // Initialize accumulator
                    for (k = 0; k < K; k = k + 1) begin
                        // Correct multiplication with subtraction of zero points
                        temp_mult = (A_q[i][k] - zp_A) * (B_q[k][j] - zp_B);
                        C_acc[i][j] <= C_acc[i][j] + temp_mult;
                    end
                end
            end

            // Step 4: Dequantization Process
            combined_scale <= scale_A * scale_B;
            for (i = 0; i < VLEN; i = i + 1) begin
                for (j = 0; j < VLEN; j = j + 1) begin
                    // Convert fixed-point result to floating-point-like format
                    C_fp[(i*VLEN+j)*FP_W +: FP_W] <= (C_acc[i][j] * combined_scale) >>> (2 * SCALE_Q);
                end
            end

            // Step 5: Control Logic
            done <= 1; // Set done signal
        end else begin
            done <= 0;
        end
    end

endmodule
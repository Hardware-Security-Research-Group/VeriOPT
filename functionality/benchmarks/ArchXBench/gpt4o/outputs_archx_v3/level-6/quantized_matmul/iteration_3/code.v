`timescale 1ns/1ps

// Main module for quantized matrix multiplication
module qgemm #(
    parameter VLEN = 8,    // Tile size
    parameter K = 64,      // Common dimension
    parameter FP_W = 32,   // Floating point width
    parameter QBW = 8,     // Quantized bit width
    parameter ACC_W = 32,  // Accumulator width
    parameter SCALE_W = 16 // Scale width
)(
    input clk,
    input rst,
    input [VLEN*K*FP_W-1:0] A_fp,    // Flattened input matrix A
    input [K*VLEN*FP_W-1:0] B_fp,    // Flattened input matrix B
    input [SCALE_W-1:0] scale_A,     // Scale for A
    input [SCALE_W-1:0] scale_B,     // Scale for B
    input [QBW-1:0] zp_A,            // Zero-point for A
    input [QBW-1:0] zp_B,            // Zero-point for B
    input start,                     // Start signal
    output reg [VLEN*VLEN*FP_W-1:0] C_fp, // Output matrix C
    output reg done                  // Done signal
);

    // Internal registers and wires
    reg [QBW-1:0] A_q [0:VLEN-1][0:K-1];
    reg [QBW-1:0] B_q [0:K-1][0:VLEN-1];
    reg signed [ACC_W-1:0] C_acc [0:VLEN-1][0:VLEN-1];

    integer i, j, k;

    // State machine control logic
    reg [1:0] state;
    localparam IDLE = 2'b00, QUANTIZE = 2'b01, COMPUTE = 2'b10, DEQUANTIZE = 2'b11;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            done <= 0;
        end else begin
            case (state)
                IDLE: begin
                    done <= 0;
                    if (start) state <= QUANTIZE;
                end
                QUANTIZE: begin
                    // Quantize A and B
                    for (i = 0; i < VLEN; i = i + 1) begin
                        for (k = 0; k < K; k = k + 1) begin
                            // Convert floating-point to integer
                            reg signed [FP_W-1:0] scaled_value;
                            scaled_value = (A_fp[(i*K + k)*FP_W +: FP_W] * scale_A) >>> 15;
                            A_q[i][k] = scaled_value + zp_A;
                        end
                    end

                    for (k = 0; k < K; k = k + 1) begin
                        for (j = 0; j < VLEN; j = j + 1) begin
                            // Convert floating-point to integer
                            reg signed [FP_W-1:0] scaled_value;
                            scaled_value = (B_fp[(k*VLEN + j)*FP_W +: FP_W] * scale_B) >>> 15;
                            B_q[k][j] = scaled_value + zp_B;
                        end
                    end
                    state <= COMPUTE;
                end
                COMPUTE: begin
                    // Perform integer matrix multiplication
                    for (i = 0; i < VLEN; i = i + 1) begin
                        for (j = 0; j < VLEN; j = j + 1) begin
                            C_acc[i][j] <= 0;
                            for (k = 0; k < K; k = k + 1) begin
                                C_acc[i][j] <= C_acc[i][j] + 
                                    (A_q[i][k] - zp_A) * (B_q[k][j] - zp_B);
                            end
                        end
                    end
                    state <= DEQUANTIZE;
                end
                DEQUANTIZE: begin
                    // Dequantize the result
                    for (i = 0; i < VLEN; i = i + 1) begin
                        for (j = 0; j < VLEN; j = j + 1) begin
                            // Convert integer to floating-point
                            reg signed [ACC_W+15:0] scaled_acc;
                            scaled_acc = C_acc[i][j] * scale_A * scale_B;
                            C_fp[(i*VLEN + j)*FP_W +: FP_W] = scaled_acc >>> 30; // Adjust shift for Q15 * Q15
                        end
                    end
                    done <= 1;
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule
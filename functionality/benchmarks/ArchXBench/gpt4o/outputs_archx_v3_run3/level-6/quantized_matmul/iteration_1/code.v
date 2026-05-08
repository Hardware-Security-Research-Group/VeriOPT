`timescale 1ns/1ns

// Define the main module qgemm
module qgemm #(
    parameter VLEN = 8,      // Tile size: M = N = VLEN
    parameter K = 64,        // Common inner dimension of matrix multiplication
    parameter FP_W = 32,     // Bit width for floating-point representation
    parameter QBW = 8,       // Bit width for quantized representation (INT8)
    parameter ACC_W = 32,    // Width for accumulator (INT32)
    parameter SCALE_W = 16,  // Width for fixed-point scale (Q15)
    parameter SCALE_Q = 15   // Number of fractional bits in scale (Q15 format)
)(
    input clk,               // Clock signal
    input rst,               // Synchronous reset
    input [VLEN*K*FP_W-1:0] A_fp, // Flattened input matrix A (M×K), in FP32 format
    input [K*VLEN*FP_W-1:0] B_fp, // Flattened input matrix B (K×N), in FP32 format
    input [SCALE_W-1:0] scale_A,  // Fixed-point scale for A (Q15)
    input [SCALE_W-1:0] scale_B,  // Fixed-point scale for B (Q15)
    input [QBW-1:0] zp_A,         // Zero-point for A
    input [QBW-1:0] zp_B,         // Zero-point for B
    input start,                  // Start signal
    output reg [VLEN*VLEN*FP_W-1:0] C_fp, // Output matrix C (M×N), dequantized back to FP32
    output reg done               // Done signal asserted when output is valid
);

    // State machine states
    typedef enum logic [2:0] {
        IDLE = 3'b000,
        QUANTIZE = 3'b001,
        GEMM = 3'b010,
        DEQUANTIZE = 3'b011,
        DONE = 3'b100
    } state_t;

    state_t state, next_state;

    // Registers for quantized matrices
    reg signed [QBW-1:0] A_q [0:VLEN-1][0:K-1];
    reg signed [QBW-1:0] B_q [0:K-1][0:VLEN-1];
    reg signed [ACC_W-1:0] C_acc [0:VLEN-1][0:VLEN-1];

    // Registers for scale conversion
    reg signed [SCALE_W-1:0] scale_A_fixed;
    reg signed [SCALE_W-1:0] scale_B_fixed;

    // Step 1: Module Declaration and Parameters are handled in the module declaration above

    // Step 2: Floating-Point to Quantized Integer Conversion
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            done <= 0;
        end else begin
            state <= next_state;
            case (state)
                QUANTIZE: begin
                    // Convert scale_A and scale_B from Q15 to fixed point
                    scale_A_fixed <= scale_A;
                    scale_B_fixed <= scale_B;

                    // Quantize A
                    for (int i = 0; i < VLEN; i = i + 1) begin
                        for (int k = 0; k < K; k = k + 1) begin
                            A_q[i][k] <= $signed(A_fp[i*K*FP_W + k*FP_W +: FP_W] * scale_A_fixed) >>> SCALE_Q + zp_A;
                        end
                    end

                    // Quantize B
                    for (int k = 0; k < K; k = k + 1) begin
                        for (int j = 0; j < VLEN; j = j + 1) begin
                            B_q[k][j] <= $signed(B_fp[k*VLEN*FP_W + j*FP_W +: FP_W] * scale_B_fixed) >>> SCALE_Q + zp_B;
                        end
                    end
                end
            endcase
        end
    end

    // Step 3: Quantized GEMM Computation
    always @(posedge clk) begin
        if (state == GEMM) begin
            for (int i = 0; i < VLEN; i = i + 1) begin
                for (int j = 0; j < VLEN; j = j + 1) begin
                    C_acc[i][j] <= 0;
                    for (int k = 0; k < K; k = k + 1) begin
                        C_acc[i][j] <= C_acc[i][j] +
                                       (A_q[i][k] - zp_A) * (B_q[k][j] - zp_B);
                    end
                end
            end
        end
    end

    // Step 4: Dequantization
    always @(posedge clk) begin
        if (state == DEQUANTIZE) begin
            for (int i = 0; i < VLEN; i = i + 1) begin
                for (int j = 0; j < VLEN; j = j + 1) begin
                    C_fp[i*VLEN*FP_W + j*FP_W +: FP_W] <= (C_acc[i][j] * scale_A_fixed * scale_B_fixed) >>> (2 * SCALE_Q);
                end
            end
            done <= 1;
        end else begin
            done <= 0;
        end
    end

    // State Transition Logic
    always @(*) begin
        case (state)
            IDLE: begin
                if (start) begin
                    next_state = QUANTIZE;
                end else begin
                    next_state = IDLE;
                end
            end
            QUANTIZE: begin
                next_state = GEMM;
            end
            GEMM: begin
                next_state = DEQUANTIZE;
            end
            DEQUANTIZE: begin
                next_state = DONE;
            end
            DONE: begin
                next_state = IDLE;
            end
        endcase
    end

endmodule
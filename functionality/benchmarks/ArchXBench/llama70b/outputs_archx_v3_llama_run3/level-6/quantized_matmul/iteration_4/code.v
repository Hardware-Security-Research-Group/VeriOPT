// Step 1: Define the module and its parameters
module qgemm #(
    parameter VLEN = 8,
    parameter K = 64,
    parameter FP_W = 32,
    parameter QBW = 8,
    parameter ACC_W = 32,
    parameter SCALE_W = 16,
    parameter SCALE_Q = 15
)
(
    input clk,
    input rst,
    input [VLEN*K*FP_W-1:0] A_fp,
    input [K*VLEN*FP_W-1:0] B_fp,
    input [SCALE_W-1:0] scale_A,
    input [SCALE_W-1:0] scale_B,
    input [QBW-1:0] zp_A,
    input [QBW-1:0] zp_B,
    input start,
    output [VLEN*VLEN*FP_W-1:0] C_fp,
    output done
);

// Step 2: Implement the quantization logic
reg [QBW-1:0] A_q [VLEN-1:0][K-1:0];
reg [QBW-1:0] B_q [K-1:0][VLEN-1:0];
reg [FP_W-1:0] scale_A_fp;
reg [FP_W-1:0] scale_B_fp;

// Convert fixed-point scale values to float
always @(posedge clk) begin
    // Step 2: Convert fixed-point scale values to float (Q15 format)
    if (scale_A[SCALE_W-1] == 1'b1) begin
        scale_A_fp <= -(2**SCALE_Q) - {scale_A[SCALE_Q-1:0], {SCALE_Q{1'b0}}};
    end else begin
        scale_A_fp <= {scale_A[SCALE_Q-1:0], {SCALE_Q{1'b0}}};
    end
    if (scale_B[SCALE_W-1] == 1'b1) begin
        scale_B_fp <= -(2**SCALE_Q) - {scale_B[SCALE_Q-1:0], {SCALE_Q{1'b0}}};
    end else begin
        scale_B_fp <= {scale_B[SCALE_Q-1:0], {SCALE_Q{1'b0}}};
    end
end

// Check for overflow or underflow when performing the dot-product calculation
always @(posedge clk) begin
    // Step 3: Check for overflow or underflow when performing the dot-product calculation
    for (int i = 0; i < VLEN; i++) begin
        for (int j = 0; j < VLEN; j++) begin
            if (C_acc[i][j] > (2**ACC_W-1)) begin
                // Handle overflow: C_acc has exceeded maximum value
                C_acc[i][j] <= (2**ACC_W-1);
            end else if (C_acc[i][j] < -(2**ACC_W-1)) begin
                // Handle underflow: C_acc has exceeded minimum value
                C_acc[i][j] <= -(2**ACC_W-1);
            end
        end
    end
end

// Quantize input matrices
always @(posedge clk) begin
    // Step 2: Quantize input matrices (handle negative values)
    for (int i = 0; i < VLEN; i++) begin
        for (int k = 0; k < K; k++) begin
            if (A_fp[(VLEN*K-1-i*K-k)*FP_W +: FP_W] >= 0) begin
                A_q[i][k] <= (A_fp[(VLEN*K-1-i*K-k)*FP_W +: FP_W] / scale_A_fp) + zp_A;
            end else begin
                A_q[i][k] <= -(~(A_fp[(VLEN*K-1-i*K-k)*FP_W +: FP_W] / scale_A_fp) + 1) + zp_A;
            end
        end
    end
    for (int k = 0; k < K; k++) begin
        for (int j = 0; j < VLEN; j++) begin
            if (B_fp[(K*VLEN-1-k*VLEN-j)*FP_W +: FP_W] >= 0) begin
                B_q[k][j] <= (B_fp[(K*VLEN-1-k*VLEN-j)*FP_W +: FP_W] / scale_B_fp) + zp_B;
            end else begin
                B_q[k][j] <= -(~(B_fp[(K*VLEN-1-k*VLEN-j)*FP_W +: FP_W] / scale_B_fp) + 1) + zp_B;
            end
        end
    end
end

// Step 3: Implement the quantized GEMM (integer domain) logic
reg [ACC_W-1:0] C_acc [VLEN-1:0][VLEN-1:0];

// Perform dot-product
always @(posedge clk) begin
    // Step 3: Perform dot-product (handle different matrix sizes)
    for (int i = 0; i < VLEN; i++) begin
        for (int j = 0; j < VLEN; j++) begin
            C_acc[i][j] <= 0;
            for (int k = 0; k < K; k++) begin
                if (i < VLEN && j < VLEN && k < K) begin
                    C_acc[i][j] <= C_acc[i][j] + (A_q[i][k] - zp_A) * (B_q[k][j] - zp_B);
                end
            end
        end
    end
end

// Step 4: Implement the dequantization logic
reg [FP_W-1:0] C_fp_reg [VLEN-1:0][VLEN-1:0];

// Dequantize accumulator
always @(posedge clk) begin
    // Step 4: Dequantize accumulator (handle different matrix sizes)
    for (int i = 0; i < VLEN; i++) begin
        for (int j = 0; j < VLEN; j++) begin
            if (i < VLEN && j < VLEN) begin
                C_fp_reg[i][j] <= C_acc[i][j] * scale_A_fp * scale_B_fp;
            end
        end
    end
end

// Step 5: Implement the control logic
reg start_reg;
reg done_reg;

// Control logic
always @(posedge clk) begin
    // Step 5: Control logic (handle start and done signals)
    if (rst) begin
        start_reg <= 0;
        done_reg <= 0;
    end else begin
        start_reg <= start;
        if (start_reg && !done_reg) begin
            done_reg <= 1;
        end
    end
end

// Step 6: Implement the data path logic
// Fix the syntax error in the continuous assignment statement
// by using a loop to assign each element of C_fp_reg to C_fp
integer i, j;
always @(posedge clk) begin
    // Step 6: Implement the data path logic (fix syntax error)
    for (i = 0; i < VLEN; i++) begin
        for (j = 0; j < VLEN; j++) begin
            C_fp[(i*VLEN+j)*FP_W +: FP_W] <= C_fp_reg[i][j];
        end
    end
end

assign done = done_reg;

endmodule
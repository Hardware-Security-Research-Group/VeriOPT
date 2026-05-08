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
    input clk,
    input rst,
    input [VLEN*K*FP_W-1:0] A_fp,
    input [K*VLEN*FP_W-1:0] B_fp,
    input [SCALE_W-1:0] scale_A,
    input [SCALE_W-1:0] scale_B,
    input [QBW-1:0] zp_A,
    input [QBW-1:0] zp_B,
    input start,
    output reg [VLEN*VLEN*FP_W-1:0] C_fp, // Fix: Declare C_fp as output reg
    output reg done // Fix: Declare done as output reg
);

// Step 2: Implement Quantization
reg [VLEN*K*QBW-1:0] A_q;
reg [K*VLEN*QBW-1:0] B_q;
always @(posedge clk) begin
    // Step 2: Implement Quantization
    // Quantize input matrices A and B
    for (int i = 0; i < VLEN; i++) begin
        for (int k = 0; k < K; k++) begin
            // Quantize A
            A_q[i*K*QBW + k*QBW + QBW-1 -: QBW] <= $signed($rtoi($realtobits($bitstoshortreal(A_fp[i*K*FP_W + k*FP_W + FP_W-1 -: FP_W])) / $bitstoshortreal(scale_A)));
            // Add zero-point to A_q
            A_q[i*K*QBW + k*QBW + QBW-1 -: QBW] <= A_q[i*K*QBW + k*QBW + QBW-1 -: QBW] + zp_A;
        end
    end
    for (int k = 0; k < K; k++) begin
        for (int j = 0; j < VLEN; j++) begin
            // Quantize B
            B_q[k*VLEN*QBW + j*QBW + QBW-1 -: QBW] <= $signed($rtoi($realtobits($bitstoshortreal(B_fp[k*VLEN*FP_W + j*FP_W + FP_W-1 -: FP_W])) / $bitstoshortreal(scale_B)));
            // Add zero-point to B_q
            B_q[k*VLEN*QBW + j*QBW + QBW-1 -: QBW] <= B_q[k*VLEN*QBW + j*QBW + QBW-1 -: QBW] + zp_B;
        end
    end
end

// Step 3: Implement Quantized GEMM
reg [VLEN*VLEN*ACC_W-1:0] C_acc;
always @(posedge clk) begin
    // Step 3: Implement Quantized GEMM
    // Perform dot-product
    for (int i = 0; i < VLEN; i++) begin
        for (int j = 0; j < VLEN; j++) begin
            // Initialize C_acc
            C_acc[i*VLEN*ACC_W + j*ACC_W + ACC_W-1 -: ACC_W] <= 0;
            // Perform dot-product
            for (int k = 0; k < K; k++) begin
                C_acc[i*VLEN*ACC_W + j*ACC_W + ACC_W-1 -: ACC_W] <= C_acc[i*VLEN*ACC_W + j*ACC_W + ACC_W-1 -: ACC_W] + (A_q[i*K*QBW + k*QBW + QBW-1 -: QBW] - zp_A) * (B_q[k*VLEN*QBW + j*QBW + QBW-1 -: QBW] - zp_B);
            end
        end
    end
end

// Step 4: Implement Dequantization
always @(posedge clk) begin
    // Step 4: Implement Dequantization
    // Dequantize C_acc
    for (int i = 0; i < VLEN; i++) begin
        for (int j = 0; j < VLEN; j++) begin
            C_fp[i*VLEN*FP_W + j*FP_W + FP_W-1 -: FP_W] <= $bitstoshortreal($signed($realtobits(C_acc[i*VLEN*ACC_W + j*ACC_W + ACC_W-1 -: ACC_W])) * $bitstoshortreal(scale_A) * $bitstoshortreal(scale_B));
        end
    end
end

// Step 5: Implement Control Logic
reg start_reg;
always @(posedge clk) begin
    // Step 5: Implement Control Logic
    // Manage flow of data through pipeline
    if (rst) begin
        start_reg <= 0;
        done <= 0; // Fix: Reset done to 0
        C_fp <= 0; // Fix: Reset C_fp to 0
    end else if (start) begin
        start_reg <= 1;
        done <= 0;
    end else if (start_reg) begin
        start_reg <= 0;
        done <= 1;
    end
end

endmodule
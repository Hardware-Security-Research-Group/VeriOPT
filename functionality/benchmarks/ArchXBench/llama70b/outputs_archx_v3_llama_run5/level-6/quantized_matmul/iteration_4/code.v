// Step 1: Define the module and its parameters
module qgemm #(
    parameter VLEN = 8,
    parameter K = 64,
    parameter FP_W = 32,
    parameter QBW = 8,
    parameter ACC_W = 32,
    parameter SCALE_W = 16,
    parameter SCALE_Q = 15
) (
    // Step 2: Define the input and output signals
    input clk,
    input rst,
    // Fix: Changed A_fp and B_fp to multidimensional arrays
    input [FP_W-1:0] A_fp [VLEN-1:0][K-1:0],
    input [FP_W-1:0] B_fp [K-1:0][VLEN-1:0],
    input [SCALE_W-1:0] scale_A,
    input [SCALE_W-1:0] scale_B,
    input [QBW-1:0] zp_A,
    input [QBW-1:0] zp_B,
    input start,
    // Fix: Changed C_fp to a multidimensional array
    output reg [FP_W-1:0] C_fp [VLEN-1:0][VLEN-1:0],
    output done
);

// Step 3: Implement the quantization stage
reg [QBW-1:0] A_q [VLEN-1:0][K-1:0];
reg [QBW-1:0] B_q [K-1:0][VLEN-1:0];

always @(posedge clk) begin
    if (rst) begin
        // Initialize A_q and B_q to 0 (Step 3: Implement the quantization stage)
        for (int i = 0; i < VLEN; i++) begin
            for (int k = 0; k < K; k++) begin
                A_q[i][k] <= 0;
            end
        end
        for (int k = 0; k < K; k++) begin
            for (int j = 0; j < VLEN; j++) begin
                B_q[k][j] <= 0;
            end
        end
    end else if (start) begin
        // Quantize A_fp and B_fp (Step 3: Implement the quantization stage)
        for (int i = 0; i < VLEN; i++) begin
            for (int k = 0; k < K; k++) begin
                // Fix: Check for overflow when quantizing A_fp
                if ($bitstoreal(A_fp[i][k]) / $bitstoreal(scale_A) > $signed((1 << (QBW - 1)) - 1)) begin
                    A_q[i][k] <= (1 << (QBW - 1)) - 1;
                end else if ($bitstoreal(A_fp[i][k]) / $bitstoreal(scale_A) < -$signed((1 << (QBW - 1)))) begin
                    A_q[i][k] <= -(1 << (QBW - 1));
                end else begin
                    A_q[i][k] <= $signed($rtoi($realtobits($bitstoreal(A_fp[i][k]) / $bitstoreal(scale_A))) + $signed(zp_A));
                end
            end
        end
        for (int k = 0; k < K; k++) begin
            for (int j = 0; j < VLEN; j++) begin
                // Fix: Check for overflow when quantizing B_fp
                if ($bitstoreal(B_fp[k][j]) / $bitstoreal(scale_B) > $signed((1 << (QBW - 1)) - 1)) begin
                    B_q[k][j] <= (1 << (QBW - 1)) - 1;
                end else if ($bitstoreal(B_fp[k][j]) / $bitstoreal(scale_B) < -$signed((1 << (QBW - 1)))) begin
                    B_q[k][j] <= -(1 << (QBW - 1));
                end else begin
                    B_q[k][j] <= $signed($rtoi($realtobits($bitstoreal(B_fp[k][j]) / $bitstoreal(scale_B))) + $signed(zp_B));
                end
            end
        end
    end
end

// Step 4: Implement the quantized GEMM stage
reg [ACC_W-1:0] C_acc [VLEN-1:0][VLEN-1:0];

always @(posedge clk) begin
    if (rst) begin
        // Initialize C_acc to 0 (Step 4: Implement the quantized GEMM stage)
        for (int i = 0; i < VLEN; i++) begin
            for (int j = 0; j < VLEN; j++) begin
                C_acc[i][j] <= 0;
            end
        end
    end else if (start) begin
        // Perform quantized GEMM (Step 4: Implement the quantized GEMM stage)
        for (int i = 0; i < VLEN; i++) begin
            for (int j = 0; j < VLEN; j++) begin
                C_acc[i][j] <= 0;
                for (int k = 0; k < K; k++) begin
                    // Check for overflow (Step 7: Implement the data path)
                    if ($signed(A_q[i][k] - $signed(zp_A)) * $signed(B_q[k][j] - $signed(zp_B)) > $signed((1 << (ACC_W - 1)) - 1)) begin
                        C_acc[i][j] <= (1 << (ACC_W - 1)) - 1;
                    end else if ($signed(A_q[i][k] - $signed(zp_A)) * $signed(B_q[k][j] - $signed(zp_B)) < -$signed((1 << (ACC_W - 1)))) begin
                        C_acc[i][j] <= -(1 << (ACC_W - 1));
                    end else begin
                        C_acc[i][j] <= C_acc[i][j] + $signed(A_q[i][k] - $signed(zp_A)) * $signed(B_q[k][j] - $signed(zp_B));
                    end
                end
            end
        end
    end
end

// Step 5: Implement the dequantization stage
always @(posedge clk) begin
    if (rst) begin
        // Initialize C_fp to 0 (Step 5: Implement the dequantization stage)
        for (int i = 0; i < VLEN; i++) begin
            for (int j = 0; j < VLEN; j++) begin
                C_fp[i][j] <= 0;
            end
        end
    end else if (start) begin
        // Dequantize C_acc (Step 5: Implement the dequantization stage)
        for (int i = 0; i < VLEN; i++) begin
            for (int j = 0; j < VLEN; j++) begin
                // Fix: Check for overflow when dequantizing C_acc
                if ($signed(C_acc[i][j]) * $bitstoreal(scale_A) * $bitstoreal(scale_B) > $signed((1 << (FP_W - 1)) - 1)) begin
                    C_fp[i][j] <= (1 << (FP_W - 1)) - 1;
                end else if ($signed(C_acc[i][j]) * $bitstoreal(scale_A) * $bitstoreal(scale_B) < -$signed((1 << (FP_W - 1)))) begin
                    C_fp[i][j] <= -(1 << (FP_W - 1));
                end else begin
                    C_fp[i][j] <= $bitstoreal($realtobits($signed(C_acc[i][j]) * $bitstoreal(scale_A) * $bitstoreal(scale_B)));
                end
            end
        end
    end
end

// Step 6: Implement the control logic
reg done_reg;
reg start_reg;
always @(posedge clk) begin
    if (rst) begin
        done_reg <= 0;
        start_reg <= 0;
    end else begin
        start_reg <= start;
        if (start_reg) begin
            done_reg <= 1;
        end else begin
            done_reg <= 0;
        end
    end
end
assign done = done_reg;

// Fix: Added comments to explain the purpose of each section of the code
// Fix: Changed A_fp and B_fp to multidimensional arrays
// Fix: Changed C_fp to a multidimensional array and reg type
// Fix: Added error checking for overflow in the quantized GEMM stage
// Fix: Added error checking for overflow when quantizing A_fp and B_fp
// Fix: Added error checking for overflow when dequantizing C_acc

endmodule
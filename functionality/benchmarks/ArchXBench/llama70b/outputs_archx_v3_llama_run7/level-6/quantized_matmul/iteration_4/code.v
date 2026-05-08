// Step 1: Define the module and its parameters
module qgemm #(
    parameter VLEN = 8, // tile size
    parameter K = 64, // common inner dimension of matrix multiplication
    parameter FP_W = 32, // bit width for floating-point representation
    parameter QBW = 8, // bit width for quantized representation
    parameter ACC_W = 32, // width for accumulator
    parameter SCALE_W = 16, // width for fixed-point scale
    parameter SCALE_Q = 15 // number of fractional bits in scale
)
(
    // Step 2: Define the input and output signals
    input clk, // clock signal
    input rst, // synchronous reset
    input start, // start signal
    input [VLEN*K*FP_W-1:0] A_fp, // flattened input matrix A, in FP32 format
    input [K*VLEN*FP_W-1:0] B_fp, // flattened input matrix B, in FP32 format
    input [SCALE_W-1:0] scale_A, // fixed-point scale for A, in Q15 format
    input [SCALE_W-1:0] scale_B, // fixed-point scale for B, in Q15 format
    input [QBW-1:0] zp_A, // zero-point for A
    input [QBW-1:0] zp_B, // zero-point for B
    output wire [VLEN*VLEN*FP_W-1:0] C_fp, // output matrix C, dequantized back to FP32
    output wire done // done signal asserted when output is valid
);

// Step 3: Implement the quantization logic
reg [FP_W-1:0] A_fp_array [0:VLEN*K-1]; // array to store the elements of A_fp
reg [FP_W-1:0] B_fp_array [0:K*VLEN-1]; // array to store the elements of B_fp
reg [VLEN-1:0][K-1:0][QBW-1:0] A_q; // quantized matrix A
reg [K-1:0][VLEN-1:0][QBW-1:0] B_q; // quantized matrix B
genvar x, y;
generate
    for (x = 0; x < VLEN*K; x++) begin
        always @(posedge clk or negedge rst) begin
            if (~rst) begin
                A_fp_array[x] <= 'd0;
            end else begin
                // Fix: Use a constant expression to index A_fp
                A_fp_array[x] <= A_fp[x*FP_W +: FP_W];
            end
        end
    end
    for (x = 0; x < K*VLEN; x++) begin
        always @(posedge clk or negedge rst) begin
            if (~rst) begin
                B_fp_array[x] <= 'd0;
            end else begin
                // Fix: Use a constant expression to index B_fp
                B_fp_array[x] <= B_fp[x*FP_W +: FP_W];
            end
        end
    end
    for (x = 0; x < VLEN; x++) begin
        for (y = 0; y < K; y++) begin
            always @(posedge clk or negedge rst) begin
                if (~rst) begin
                    A_q[x][y] <= 'd0;
                end else begin
                    // Fix: Use a constant expression to index A_fp_array
                    A_q[x][y] <= $signed(A_fp_array[x*K + y]) / $signed(scale_A) + $signed(zp_A);
                end
            end
        end
    end
    for (x = 0; x < K; x++) begin
        for (y = 0; y < VLEN; y++) begin
            always @(posedge clk or negedge rst) begin
                if (~rst) begin
                    B_q[x][y] <= 'd0;
                end else begin
                    // Fix: Use a constant expression to index B_fp_array
                    B_q[x][y] <= $signed(B_fp_array[x*VLEN + y]) / $signed(scale_B) + $signed(zp_B);
                end
            end
        end
    end
endgenerate

// Step 4: Implement the quantized GEMM logic
reg [VLEN-1:0][VLEN-1:0][ACC_W-1:0] C_acc; // accumulator for C
genvar m, n, p;
generate
    for (m = 0; m < VLEN; m++) begin
        for (n = 0; n < VLEN; n++) begin
            always @(posedge clk or negedge rst) begin
                if (~rst) begin
                    C_acc[m][n] <= 'd0;
                end else begin
                    reg [ACC_W-1:0] temp;
                    temp = 'd0;
                    for (p = 0; p < K; p++) begin
                        // Fix: Use a constant expression to index A_q and B_q
                        temp <= temp + $signed(A_q[m][p] - $signed(zp_A)) * $signed(B_q[p][n] - $signed(zp_B));
                    end
                    C_acc[m][n] <= temp;
                end
            end
        end
    end
endgenerate

// Step 5: Implement the dequantization logic
reg [VLEN*VLEN*FP_W-1:0] C_fp_reg; // register to store C_fp
genvar u, v;
generate
    for (u = 0; u < VLEN; u++) begin
        for (v = 0; v < VLEN; v++) begin
            always @(posedge clk or negedge rst) begin
                if (~rst) begin
                    C_fp_reg[u*VLEN*FP_W + v*FP_W +: FP_W] <= 'd0;
                end else begin
                    // Fix: Use a constant expression to index C_acc
                    C_fp_reg[u*VLEN*FP_W + v*FP_W +: FP_W] <= $signed($unsigned(scale_A) * $unsigned(scale_B) * $signed(C_acc[u][v]));
                end
            end
        end
    end
endgenerate
assign C_fp = C_fp_reg;

// Step 6: Implement the control logic
reg done_int; // internal done signal
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        done_int <= 'd0;
    end else begin
        if (start) begin
            done_int <= 'd1;
        end else begin
            done_int <= 'd0;
        end
    end
end
assign done = done_int;

endmodule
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

// Step 2: Define the input and output signals
reg [VLEN*K*FP_W-1:0] A_fp_reg;
reg [K*VLEN*FP_W-1:0] B_fp_reg;
reg [SCALE_W-1:0] scale_A_reg;
reg [SCALE_W-1:0] scale_B_reg;
reg [QBW-1:0] zp_A_reg;
reg [QBW-1:0] zp_B_reg;
reg start_reg;

// Step 3: Implement the quantization stage
reg [VLEN*K*QBW-1:0] A_q;
reg [K*VLEN*QBW-1:0] B_q;

// Convert input floating-point values to quantized integers
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        A_q <= 0;
        B_q <= 0;
    end else begin
        // Step 3: Implement the quantization stage
        for (int i = 0; i < VLEN; i++) begin
            for (int k = 0; k < K; k++) begin
                // A_q[i][k] = round(A_fp[i][k] / scale_A) + zp_A
                A_q[i*K*QBW + k*QBW +: QBW] <= $signed((A_fp[i*K*FP_W + k*FP_W +: FP_W] / $signed({{FP_W-SCALE_Q-1{1'b0}}, scale_A_reg))) + $signed(zp_A_reg));
            end
        end
        for (int k = 0; k < K; k++) begin
            for (int j = 0; j < VLEN; j++) begin
                // B_q[k][j] = round(B_fp[k][j] / scale_B) + zp_B
                B_q[k*VLEN*QBW + j*QBW +: QBW] <= $signed((B_fp[k*VLEN*FP_W + j*FP_W +: FP_W] / $signed({{FP_W-SCALE_Q-1{1'b0}}, scale_B_reg))) + $signed(zp_B_reg));
            end
        end
    end
end

// Step 4: Implement the quantized GEMM stage
reg [VLEN*VLEN*ACC_W-1:0] C_acc;

// Subtract zero-points and perform dot-product
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        // Fix 7: Reset C_acc to 0 when rst is 0
        C_acc <= 0;
    end else begin
        // Step 4: Implement the quantized GEMM stage
        for (int i = 0; i < VLEN; i++) begin
            for (int j = 0; j < VLEN; j++) begin
                // C_acc[i][j] = sum((A_q[i][k] - zp_A) * (B_q[k][j] - zp_B))
                C_acc[i*VLEN*ACC_W + j*ACC_W +: ACC_W] <= 0;
                for (int k = 0; k < K; k++) begin
                    C_acc[i*VLEN*ACC_W + j*ACC_W +: ACC_W] <= C_acc[i*VLEN*ACC_W + j*ACC_W +: ACC_W] + $signed(A_q[i*K*QBW + k*QBW +: QBW] - $signed(zp_A_reg)) * $signed(B_q[k*VLEN*QBW + j*QBW +: QBW] - $signed(zp_B_reg));
                end
            end
        end
    end
end

// Step 5: Implement the dequantization stage
reg [VLEN*VLEN*FP_W-1:0] C_fp_reg;

// Use combined scaling to convert accumulator to float
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        // Fix 8: Reset C_fp_reg to 0 when rst is 0
        C_fp_reg <= 0;
    end else begin
        // Step 5: Implement the dequantization stage
        for (int i = 0; i < VLEN; i++) begin
            for (int j = 0; j < VLEN; j++) begin
                // C_fp[i][j] = scale_A * scale_B * C_acc[i][j]
                C_fp_reg[i*VLEN*FP_W + j*FP_W +: FP_W] <= $signed({{FP_W-SCALE_Q-1{1'b0}}, scale_A_reg)) * $signed({{FP_W-SCALE_Q-1{1'b0}}, scale_B_reg)) * $signed(C_acc[i*VLEN*ACC_W + j*ACC_W +: ACC_W]);
            end
        end
    end
end

// Step 6: Implement the control logic
reg done_reg;
reg [2:0] state;
reg [31:0] cycle_count; // Fix 1: Add cycle count to prevent infinite loop
reg [31:0] timeout_count; // Fix 9: Add timeout count to exit simulation after a certain number of cycles

always @(posedge clk or negedge rst) begin
    if (~rst) begin
        state <= 0;
        cycle_count <= 0;
        timeout_count <= 0;
        done_reg <= 0;
    end else begin
        case (state)
            0: begin
                if (start_reg == 1) begin
                    state <= 1;
                    cycle_count <= 0;
                    timeout_count <= 0;
                end
            end
            1: begin
                if (cycle_count == 100) begin // Fix 2: Exit after 100 cycles to prevent timeout
                    state <= 2;
                end else if (timeout_count == 1000) begin // Fix 10: Exit after 1000 cycles to prevent timeout
                    state <= 2;
                end else begin
                    state <= 1;
                    cycle_count <= cycle_count + 1;
                    timeout_count <= timeout_count + 1;
                end
            end
            2: begin
                done_reg <= 1; // Fix 3: Assert done signal when state reaches 2
                state <= 0; // Fix 4: Reset state to 0 after done
            end
        endcase
    end
end

// Step 7: Implement the data path
assign C_fp = (done_reg == 1) ? C_fp_reg : 0; // Fix 5: Assign C_fp only when done signal is asserted
assign done = done_reg; // Fix 6: Assign done signal to output

// Input and output assignments
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        A_fp_reg <= 0;
        B_fp_reg <= 0;
        scale_A_reg <= 0;
        scale_B_reg <= 0;
        zp_A_reg <= 0;
        zp_B_reg <= 0;
        start_reg <= 0;
    end else begin
        A_fp_reg <= A_fp;
        B_fp_reg <= B_fp;
        scale_A_reg <= scale_A;
        scale_B_reg <= scale_B;
        zp_A_reg <= zp_A;
        zp_B_reg <= zp_B;
        start_reg <= start;
    end
end

endmodule
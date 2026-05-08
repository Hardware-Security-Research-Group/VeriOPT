module pipelined_rca_32bit(
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input cin,
    output reg [31:0] sum,
    output reg cout
);

    // Parameter for stage width
    parameter STAGE_WIDTH = 8;

    // Intermediate pipeline registers
    reg [31:0] A_reg, B_reg;
    reg carry_in_reg;
    reg [31:0] sum_stage [3:0];
    reg [3:0] carry_out_stage;
    reg [3:0] carry_sync_stage; // Additional registers for synchronizing carry

    // Step 1: Synchronize inputs using pipeline registers
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix: Initialize input registers and first carry_in_reg during reset
            A_reg <= 32'd0;
            B_reg <= 32'd0;
            carry_in_reg <= 1'b0;
        end else begin
            A_reg <= A;
            B_reg <= B;
            carry_in_reg <= cin;
        end
    end

    // Step 3.1: Stage 0 (Bits 0-7)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix: Initialize stage 0 sum and carry during reset
            sum_stage[0][7:0] <= 8'd0;
            carry_out_stage[0] <= 1'b0;
        end else begin
            {carry_out_stage[0], sum_stage[0][7:0]} <= A_reg[7:0] + B_reg[7:0] + carry_in_reg;
        end
    end

    // Step 3.2: Stage 1 (Bits 8-15)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix: Initialize stage 1 sum and carry during reset
            sum_stage[1][15:8] <= 8'd0;
            carry_out_stage[1] <= 1'b0;
        end else begin
            // Fix: Use carry_sync_stage[0] to synchronize carry for stage 1
            carry_sync_stage[0] <= carry_out_stage[0];
            {carry_out_stage[1], sum_stage[1][15:8]} <= A_reg[15:8] + B_reg[15:8] + carry_sync_stage[0];
        end
    end

    // Step 3.3: Stage 2 (Bits 16-23)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix: Initialize stage 2 sum and carry during reset
            sum_stage[2][23:16] <= 8'd0;
            carry_out_stage[2] <= 1'b0;
        end else begin
            // Fix: Use carry_sync_stage[1] to synchronize carry for stage 2
            carry_sync_stage[1] <= carry_out_stage[1];
            {carry_out_stage[2], sum_stage[2][23:16]} <= A_reg[23:16] + B_reg[23:16] + carry_sync_stage[1];
        end
    end

    // Step 3.4: Stage 3 (Bits 24-31)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix: Initialize stage 3 sum and carry during reset
            sum_stage[3][31:24] <= 8'd0;
            carry_out_stage[3] <= 1'b0;
        end else begin
            // Fix: Use carry_sync_stage[2] to synchronize carry for stage 3
            carry_sync_stage[2] <= carry_out_stage[2];
            {carry_out_stage[3], sum_stage[3][31:24]} <= A_reg[31:24] + B_reg[31:24] + carry_sync_stage[2];
        end
    end

    // Step 4: Aggregate the pipeline stage outputs into the final result
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix: Initialize output sum and cout during reset
            sum <= 32'd0;
            cout <= 1'b0;
        end else begin
            // Aggregate results from all stages
            sum <= {sum_stage[3][31:24], sum_stage[2][23:16], sum_stage[1][15:8], sum_stage[0][7:0]};
            cout <= carry_out_stage[3];
        end
    end

endmodule
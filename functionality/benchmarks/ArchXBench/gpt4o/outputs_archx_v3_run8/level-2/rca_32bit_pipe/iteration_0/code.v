module pipelined_rca_32bit(
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input cin,
    output reg [31:0] sum,
    output reg cout
);

    // Internal registers for pipeline stages
    reg [7:0] stage1_sum, stage2_sum, stage3_sum, stage4_sum;
    reg stage1_carry, stage2_carry, stage3_carry, stage4_carry;
    reg stage1_carry_in, stage2_carry_in, stage3_carry_in, stage4_carry_in;

    // Pipeline registers
    reg [7:0] reg_stage1_sum, reg_stage2_sum, reg_stage3_sum, reg_stage4_sum;
    reg reg_stage1_carry, reg_stage2_carry, reg_stage3_carry, reg_stage4_carry;

    // Step 3: Pipeline Stage 1 (Bits 0-7)
    always @(*) begin
        {stage1_carry, stage1_sum} = A[7:0] + B[7:0] + cin;
    end

    // Step 4: Pipeline Stage 2 (Bits 8-15)
    always @(*) begin
        {stage2_carry, stage2_sum} = A[15:8] + B[15:8] + reg_stage1_carry;
    end

    // Step 5: Pipeline Stage 3 (Bits 16-23)
    always @(*) begin
        {stage3_carry, stage3_sum} = A[23:16] + B[23:16] + reg_stage2_carry;
    end

    // Step 6: Pipeline Stage 4 (Bits 24-31)
    always @(*) begin
        {stage4_carry, stage4_sum} = A[31:24] + B[31:24] + reg_stage3_carry;
    end

    // Synchronous Logic for Pipeline Registers
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Step 8: Reset Logic
            reg_stage1_sum <= 8'd0;
            reg_stage1_carry <= 1'b0;
            reg_stage2_sum <= 8'd0;
            reg_stage2_carry <= 1'b0;
            reg_stage3_sum <= 8'd0;
            reg_stage3_carry <= 1'b0;
            reg_stage4_sum <= 8'd0;
            reg_stage4_carry <= 1'b0;
        end else begin
            // Step 9: Clocking Logic
            reg_stage1_sum <= stage1_sum;
            reg_stage1_carry <= stage1_carry;
            reg_stage2_sum <= stage2_sum;
            reg_stage2_carry <= stage2_carry;
            reg_stage3_sum <= stage3_sum;
            reg_stage3_carry <= stage3_carry;
            reg_stage4_sum <= stage4_sum;
            reg_stage4_carry <= stage4_carry;
        end
    end

    // Step 7: Output Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum <= 32'd0;
            cout <= 1'b0;
        end else begin
            sum <= {reg_stage4_sum, reg_stage3_sum, reg_stage2_sum, reg_stage1_sum};
            cout <= reg_stage4_carry;
        end
    end

endmodule
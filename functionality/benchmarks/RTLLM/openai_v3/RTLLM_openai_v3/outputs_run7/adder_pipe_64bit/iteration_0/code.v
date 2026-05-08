module adder_pipe_64bit (
    input clk,
    input rst_n,
    input i_en,
    input [63:0] adda,
    input [63:0] addb,
    output reg [64:0] result,
    output reg o_en
);

    // Step 2: Register and Wire Declaration
    reg [63:0] adda_reg1, adda_reg2, adda_reg3;
    reg [63:0] addb_reg1, addb_reg2, addb_reg3;
    reg [64:0] sum_stage1, sum_stage2, sum_stage3;
    reg en_stage1, en_stage2, en_stage3;

    // Intermediate carry registers
    wire [64:0] carry_stage1, carry_stage2, carry_stage3;

    // Step 3: Pipeline Stage Implementation
    // Pipeline Stage 1
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            adda_reg1 <= 64'd0;
            addb_reg1 <= 64'd0;
            sum_stage1 <= 65'd0;
            en_stage1 <= 1'b0;
        end else if (i_en) begin
            adda_reg1 <= adda;
            addb_reg1 <= addb;
            {carry_stage1, sum_stage1[63:0]} <= adda + addb; // 64-bit addition
            sum_stage1[64] <= carry_stage1[64]; // Carry out for stage 1
            en_stage1 <= i_en;
        end
    end

    // Pipeline Stage 2
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            adda_reg2 <= 64'd0;
            addb_reg2 <= 64'd0;
            sum_stage2 <= 65'd0;
            en_stage2 <= 1'b0;
        end else begin
            adda_reg2 <= adda_reg1;
            addb_reg2 <= addb_reg1;
            {carry_stage2, sum_stage2[63:0]} <= sum_stage1[63:0] + carry_stage1[63:0];
            sum_stage2[64] <= carry_stage2[64]; // Carry out for stage 2
            en_stage2 <= en_stage1;
        end
    end

    // Pipeline Stage 3
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sum_stage3 <= 65'd0;
            en_stage3 <= 1'b0;
        end else begin
            sum_stage3 <= sum_stage2;
            en_stage3 <= en_stage2;
        end
    end

    // Step 4: Output Enable Signal Synchronization
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            result <= 65'd0;
            o_en <= 1'b0;
        end else begin
            result <= sum_stage3;
            o_en <= en_stage3;
        end
    end

endmodule
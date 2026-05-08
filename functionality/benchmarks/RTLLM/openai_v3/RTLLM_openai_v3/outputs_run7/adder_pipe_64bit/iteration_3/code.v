module adder_pipe_64bit #(
    parameter DATA_WIDTH = 64,  // Fix: Added parameter for data width
    parameter STG_WIDTH = 3     // Fix: Adjusted parameter for pipeline stages to match design
) (
    input clk,
    input rst_n,
    input i_en,
    input [DATA_WIDTH-1:0] adda,
    input [DATA_WIDTH-1:0] addb,
    output reg [DATA_WIDTH:0] result,
    output reg o_en
);

    // Register and Wire Declaration
    reg [DATA_WIDTH-1:0] adda_reg1, adda_reg2, adda_reg3;
    reg [DATA_WIDTH-1:0] addb_reg1, addb_reg2, addb_reg3;
    reg [DATA_WIDTH:0] sum_stage1, sum_stage2, sum_stage3;
    reg en_stage1, en_stage2, en_stage3;

    // Change to Register: Intermediate carry registers
    reg [DATA_WIDTH:0] carry_stage1, carry_stage2;  // Fix: Changed from wire to reg

    // Pipeline Stage Implementation
    // Pipeline Stage 1
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            adda_reg1 <= {DATA_WIDTH{1'b0}};
            addb_reg1 <= {DATA_WIDTH{1'b0}};
            sum_stage1 <= {(DATA_WIDTH+1){1'b0}};
            en_stage1 <= 1'b0;
        end else if (i_en) begin
            adda_reg1 <= adda;
            addb_reg1 <= addb;
            {carry_stage1, sum_stage1[DATA_WIDTH-1:0]} <= adda + addb; // 64-bit addition
            sum_stage1[DATA_WIDTH] <= carry_stage1[DATA_WIDTH]; // Carry out for stage 1
            en_stage1 <= i_en;
        end
    end

    // Pipeline Stage 2
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            adda_reg2 <= {DATA_WIDTH{1'b0}};
            addb_reg2 <= {DATA_WIDTH{1'b0}};
            sum_stage2 <= {(DATA_WIDTH+1){1'b0}};
            en_stage2 <= 1'b0;
        end else begin
            adda_reg2 <= adda_reg1;
            addb_reg2 <= addb_reg1;
            {carry_stage2, sum_stage2[DATA_WIDTH-1:0]} <= sum_stage1[DATA_WIDTH-1:0] + carry_stage1[DATA_WIDTH-1:0];
            sum_stage2[DATA_WIDTH] <= carry_stage2[DATA_WIDTH]; // Carry out for stage 2
            en_stage2 <= en_stage1;
        end
    end

    // Pipeline Stage 3
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sum_stage3 <= {(DATA_WIDTH+1){1'b0}};
            en_stage3 <= 1'b0;
        end else begin
            sum_stage3 <= sum_stage2;
            en_stage3 <= en_stage2;
        end
    end

    // Output Enable Signal Synchronization
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            result <= {(DATA_WIDTH+1){1'b0}};
            o_en <= 1'b0;
        end else begin
            result <= sum_stage3;
            o_en <= en_stage3;
        end
    end

endmodule
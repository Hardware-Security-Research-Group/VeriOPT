// Step 1: Module Declaration
module adder_pipe_64bit(
    input clk,
    input rst_n,
    input i_en,
    input [63:0] adda,
    input [63:0] addb,
    output reg [64:0] result,
    output reg o_en
);

// Step 2: Parameter and Register Declaration
parameter WIDTH = 64;
reg [WIDTH-1:0] stage1_adda; // Step 2: Declare registers for input operands
reg [WIDTH-1:0] stage2_adda;
reg [WIDTH-1:0] stage3_adda;
reg [WIDTH-1:0] stage4_adda;
reg [WIDTH-1:0] stage5_adda;
reg [WIDTH-1:0] stage6_adda;
reg [WIDTH-1:0] stage7_adda;
reg [WIDTH-1:0] stage8_adda;

reg [WIDTH-1:0] stage1_addb; // Step 2: Declare registers for input operands
reg [WIDTH-1:0] stage2_addb;
reg [WIDTH-1:0] stage3_addb;
reg [WIDTH-1:0] stage4_addb;
reg [WIDTH-1:0] stage5_addb;
reg [WIDTH-1:0] stage6_addb;
reg [WIDTH-1:0] stage7_addb;
reg [WIDTH-1:0] stage8_addb;

reg [WIDTH-1:0] stage1_sum; // Step 2: Declare registers for sum values
reg [WIDTH-1:0] stage2_sum;
reg [WIDTH-1:0] stage3_sum;
reg [WIDTH-1:0] stage4_sum;
reg [WIDTH-1:0] stage5_sum;
reg [WIDTH-1:0] stage6_sum;
reg [WIDTH-1:0] stage7_sum;
reg [WIDTH-1:0] stage8_sum;

reg stage1_cout; // Step 2: Declare registers for carry signals
reg stage2_cout;
reg stage3_cout;
reg stage4_cout;
reg stage5_cout;
reg stage6_cout;
reg stage7_cout;
reg stage8_cout;

reg i_en_sync1; // Step 2: Declare registers for synchronized input enable signal
reg i_en_sync2;

// Step 3: Pipeline Stage 1
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 3: Reset pipeline registers
        i_en_sync1 <= 1'b0;
        i_en_sync2 <= 1'b0;
    end else begin
        // Step 3: Synchronize input enable signal
        i_en_sync1 <= i_en;
        i_en_sync2 <= i_en_sync1;
    end
end

// Step 4: Pipeline Stages 2-63
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 4: Reset input operand registers
        stage1_adda <= 'd0;
        stage2_adda <= 'd0;
        stage3_adda <= 'd0;
        stage4_adda <= 'd0;
        stage5_adda <= 'd0;
        stage6_adda <= 'd0;
        stage7_adda <= 'd0;
        stage8_adda <= 'd0;
    end else if (i_en_sync2) begin
        // Step 4: Load input operands into pipeline registers
        stage1_adda <= adda[7:0];
        stage2_adda <= adda[15:8];
        stage3_adda <= adda[23:16];
        stage4_adda <= adda[31:24];
        stage5_adda <= adda[39:32];
        stage6_adda <= adda[47:40];
        stage7_adda <= adda[55:48];
        stage8_adda <= adda[63:56];
    end
end

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 4: Reset input operand registers
        stage1_addb <= 'd0;
        stage2_addb <= 'd0;
        stage3_addb <= 'd0;
        stage4_addb <= 'd0;
        stage5_addb <= 'd0;
        stage6_addb <= 'd0;
        stage7_addb <= 'd0;
        stage8_addb <= 'd0;
    end else if (i_en_sync2) begin
        // Step 4: Load input operands into pipeline registers
        stage1_addb <= addb[7:0];
        stage2_addb <= addb[15:8];
        stage3_addb <= addb[23:16];
        stage4_addb <= addb[31:24];
        stage5_addb <= addb[39:32];
        stage6_addb <= addb[47:40];
        stage7_addb <= addb[55:48];
        stage8_addb <= addb[63:56];
    end
end

// Step 5: Output Stage
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 5: Reset sum and carry registers
        stage1_sum <= 'd0;
        stage2_sum <= 'd0;
        stage3_sum <= 'd0;
        stage4_sum <= 'd0;
        stage5_sum <= 'd0;
        stage6_sum <= 'd0;
        stage7_sum <= 'd0;
        stage8_sum <= 'd0;
    end else if (i_en_sync2) begin
        // Step 5: Calculate sum values
        stage1_sum <= stage1_adda + stage1_addb;
        stage2_sum <= stage2_adda + stage2_addb;
        stage3_sum <= stage3_adda + stage3_addb;
        stage4_sum <= stage4_adda + stage4_addb;
        stage5_sum <= stage5_adda + stage5_addb;
        stage6_sum <= stage6_adda + stage6_addb;
        stage7_sum <= stage7_adda + stage7_addb;
        stage8_sum <= stage8_adda + stage8_addb;
    end
end

// Step 6: Carry Signals
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 6: Reset carry registers
        stage1_cout <= 1'b0;
        stage2_cout <= 1'b0;
        stage3_cout <= 1'b0;
        stage4_cout <= 1'b0;
        stage5_cout <= 1'b0;
        stage6_cout <= 1'b0;
        stage7_cout <= 1'b0;
        stage8_cout <= 1'b0;
    end else if (i_en_sync2) begin
        // Step 6: Calculate carry signals
        stage1_cout <= (stage1_adda[0] & stage1_addb[0]) | (stage1_adda[0] & stage1_sum[0]) | (stage1_addb[0] & stage1_sum[0]);
        stage2_cout <= (stage2_adda[0] & stage2_addb[0]) | (stage2_adda[0] & stage2_sum[0]) | (stage2_addb[0] & stage2_sum[0]);
        stage3_cout <= (stage3_adda[0] & stage3_addb[0]) | (stage3_adda[0] & stage3_sum[0]) | (stage3_addb[0] & stage3_sum[0]);
        stage4_cout <= (stage4_adda[0] & stage4_addb[0]) | (stage4_adda[0] & stage4_sum[0]) | (stage4_addb[0] & stage4_sum[0]);
        stage5_cout <= (stage5_adda[0] & stage5_addb[0]) | (stage5_adda[0] & stage5_sum[0]) | (stage5_addb[0] & stage5_sum[0]);
        stage6_cout <= (stage6_adda[0] & stage6_addb[0]) | (stage6_adda[0] & stage6_sum[0]) | (stage6_addb[0] & stage6_sum[0]);
        stage7_cout <= (stage7_adda[0] & stage7_addb[0]) | (stage7_adda[0] & stage7_sum[0]) | (stage7_addb[0] & stage7_sum[0]);
        stage8_cout <= (stage8_adda[0] & stage8_addb[0]) | (stage8_adda[0] & stage8_sum[0]) | (stage8_addb[0] & stage8_sum[0]);
    end
end

// Step 7: Output Result
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 7: Reset output result and enable signal
        result <= 'd0;
        o_en <= 1'b0;
    end else if (i_en_sync2) begin
        // Step 7: Assign output result and enable signal
        result <= {stage8_cout, stage8_sum, stage7_sum, stage6_sum, stage5_sum, stage4_sum, stage3_sum, stage2_sum, stage1_sum};
        o_en <= 1'b1;
    end else begin
        // Step 7: Reset output enable signal
        o_en <= 1'b0;
    end
end

endmodule
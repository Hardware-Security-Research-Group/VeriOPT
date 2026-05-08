// Step 1: Define the Module and Parameters
module pipelined_rca_32bit(
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input cin,
    output reg [31:0] sum,
    output reg cout
);

// Define parameters for the width of the operands and the number of pipeline stages
parameter WIDTH = 32;
parameter NUM_STAGES = 4;

// Step 2: Divide the 32-bit Addition into Four Pipeline Stages
// Each stage will compute a partial sum and produce a carry-out that serves as the carry-in for the subsequent stage
reg [7:0] stage1_sum, stage2_sum, stage3_sum, stage4_sum;
reg stage1_cout, stage2_cout, stage3_cout, stage4_cout;

// Step 3: Implement the First Pipeline Stage (Bits 0-7)
// Create a full adder for the first 8 bits of the operands with a carry-in input (cin)
// Compute the partial sum and carry-out for the first stage
// Store the intermediate sum and carry-out in pipeline registers
// Fix: Modified the always block to initialize stage1_sum, stage1_cout, stage2_sum, stage2_cout, stage3_sum, stage3_cout, stage4_sum, stage4_cout correctly on reset
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        stage1_sum <= 8'd0;
        stage1_cout <= 1'd0;
        stage2_sum <= 8'd0;
        stage2_cout <= 1'd0;
        stage3_sum <= 8'd0;
        stage3_cout <= 1'd0;
        stage4_sum <= 8'd0;
        stage4_cout <= 1'd0;
    end else begin
        // Compute the partial sum and carry-out for the first stage
        {stage1_cout, stage1_sum} <= A[7:0] + B[7:0] + cin;
        // Compute the partial sum and carry-out for the second stage
        {stage2_cout, stage2_sum} <= A[15:8] + B[15:8] + stage1_cout;
        // Compute the partial sum and carry-out for the third stage
        {stage3_cout, stage3_sum} <= A[23:16] + B[23:16] + stage2_cout;
        // Compute the final sum and carry-out for the fourth stage
        {stage4_cout, stage4_sum} <= A[31:24] + B[31:24] + stage3_cout;
    end
end

// Fix: Modified the always block to update sum and cout only on the positive edge of the clock
always @(posedge clk) begin
    if (rst) begin
        sum <= 32'd0;
        cout <= 1'd0;
    end else begin
        sum <= {stage4_sum, stage3_sum, stage2_sum, stage1_sum};
        cout <= stage4_cout;
    end
end

endmodule
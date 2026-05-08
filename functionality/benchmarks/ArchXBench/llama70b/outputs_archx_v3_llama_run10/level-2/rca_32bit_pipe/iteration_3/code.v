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
// Fix: Removed the condition if (clk) to ensure the always block updates on the positive edge of the clock
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        stage1_sum <= 8'd0;
        stage1_cout <= 1'd0;
    end else begin
        // Compute the partial sum and carry-out for the first stage
        {stage1_cout, stage1_sum} <= A[7:0] + B[7:0] + cin;
    end
end

// Step 4: Implement the Second Pipeline Stage (Bits 8-15)
// Create a full adder for the next 8 bits of the operands with a carry-in input from the previous stage
// Compute the partial sum and carry-out for the second stage
// Store the intermediate sum and carry-out in pipeline registers
// Fix: Removed the condition if (clk) to ensure the always block updates on the positive edge of the clock
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        stage2_sum <= 8'd0;
        stage2_cout <= 1'd0;
    end else begin
        // Compute the partial sum and carry-out for the second stage
        {stage2_cout, stage2_sum} <= A[15:8] + B[15:8] + stage1_cout;
    end
end

// Step 5: Implement the Third Pipeline Stage (Bits 16-23)
// Create a full adder for the next 8 bits of the operands with a carry-in input from the previous stage
// Compute the partial sum and carry-out for the third stage
// Store the intermediate sum and carry-out in pipeline registers
// Fix: Removed the condition if (clk) to ensure the always block updates on the positive edge of the clock
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        stage3_sum <= 8'd0;
        stage3_cout <= 1'd0;
    end else begin
        // Compute the partial sum and carry-out for the third stage
        {stage3_cout, stage3_sum} <= A[23:16] + B[23:16] + stage2_cout;
    end
end

// Step 6: Implement the Fourth Pipeline Stage (Bits 24-31)
// Create a full adder for the final 8 bits of the operands with a carry-in input from the previous stage
// Compute the final sum and carry-out for the fourth stage
// Store the final sum and carry-out in output registers
// Fix: Removed the condition if (clk) to ensure the always block updates on the positive edge of the clock
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        stage4_sum <= 8'd0;
        stage4_cout <= 1'd0;
    end else begin
        // Compute the final sum and carry-out for the fourth stage
        {stage4_cout, stage4_sum} <= A[31:24] + B[31:24] + stage3_cout;
    end
end

// Fix: Added an always block to update the output sum and carry-out on the positive edge of the clock
always @(posedge clk) begin
    sum <= {stage4_sum, stage3_sum, stage2_sum, stage1_sum};
    cout <= stage4_cout;
end

endmodule
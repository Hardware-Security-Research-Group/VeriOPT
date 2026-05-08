module pipelined_rca_32bit(
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input cin,
    output reg [31:0] sum,
    output reg cout
);

    // Parameters
    parameter STAGE_WIDTH = 8;   // Number of bits processed in each stage
    parameter NUM_STAGES = 4;    // Total number of pipeline stages

    // Registers for stage outputs
    reg [31:0] sum_reg;               // Stores the final sum
    reg [NUM_STAGES-1:0] carry_reg;   // Stores carry outs for each stage

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all pipeline registers
            sum_reg <= 0;
            carry_reg <= 0;
            sum <= 0;
            cout <= 0;
        end else begin
            // Stage 1 processing
            {carry_reg[0], sum_reg[7:0]} <= A[7:0] + B[7:0] + cin;
            
            // Stage 2 processing
            {carry_reg[1], sum_reg[15:8]} <= A[15:8] + B[15:8] + carry_reg[0];
            
            // Stage 3 processing
            {carry_reg[2], sum_reg[23:16]} <= A[23:16] + B[23:16] + carry_reg[1];
            
            // Stage 4 processing
            {carry_reg[3], sum_reg[31:24]} <= A[31:24] + B[31:24] + carry_reg[2];
            
            // Combine results for final output
            sum <= sum_reg;
            cout <= carry_reg[3];
        end
    end

endmodule
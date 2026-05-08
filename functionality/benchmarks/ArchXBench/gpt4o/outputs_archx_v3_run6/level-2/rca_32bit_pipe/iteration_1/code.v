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

    // Registers and Wires
    reg [31:0] A_reg[NUM_STAGES-1:0];          // Pipeline registers for operand A
    reg [31:0] B_reg[NUM_STAGES-1:0];          // Pipeline registers for operand B
    reg [NUM_STAGES-1:0] cin_reg;              // Pipeline registers for carry-in signals
    reg [31:0] sum_stage[NUM_STAGES-1:0];      // Registers to store partial sums at each stage
    reg [NUM_STAGES-1:0] cout_stage;           // Registers to store carry-out signals at each stage
    reg [NUM_STAGES:0] carry_chain;            // Changed to reg to allow assignment

    // Fix: Initialize carry chain
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset the initial carry chain with cin
            carry_chain[0] <= cin;
            
            // Reset all pipeline registers
            for (integer j = 0; j < NUM_STAGES; j = j + 1) begin
                A_reg[j] <= 32'd0;
                B_reg[j] <= 32'd0;
                cin_reg[j] <= 1'b0;
                sum_stage[j] <= 32'd0;
                cout_stage[j] <= 1'b0;
            end
            sum <= 32'd0;
            cout <= 1'b0;
        end else begin
            // Stage 1: Process first 8 bits
            A_reg[0] <= A;
            B_reg[0] <= B;
            cin_reg[0] <= carry_chain[0];
            {cout_stage[0], sum_stage[0][7:0]} <= A_reg[0][7:0] + B_reg[0][7:0] + cin_reg[0];

            // Stage 2: Process next 8 bits
            A_reg[1] <= A;
            B_reg[1] <= B;
            cin_reg[1] <= cout_stage[0];
            {cout_stage[1], sum_stage[1][15:8]} <= A_reg[1][15:8] + B_reg[1][15:8] + cin_reg[1];

            // Stage 3: Process next 8 bits
            A_reg[2] <= A;
            B_reg[2] <= B;
            cin_reg[2] <= cout_stage[1];
            {cout_stage[2], sum_stage[2][23:16]} <= A_reg[2][23:16] + B_reg[2][23:16] + cin_reg[2];

            // Stage 4: Process last 8 bits
            A_reg[3] <= A;
            B_reg[3] <= B;
            cin_reg[3] <= cout_stage[2];
            {cout_stage[3], sum_stage[3][31:24]} <= A_reg[3][31:24] + B_reg[3][31:24] + cin_reg[3];

            // Fix: Update carry_chain wires
            carry_chain[1] <= cout_stage[0];
            carry_chain[2] <= cout_stage[1];
            carry_chain[3] <= cout_stage[2];
            carry_chain[4] <= cout_stage[3];

            // Combine partial results into final sum
            sum <= {sum_stage[3][31:24], sum_stage[2][23:16], sum_stage[1][15:8], sum_stage[0][7:0]};
            cout <= cout_stage[3];
        end
    end

endmodule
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

    // Registers and Signals
    reg [31:0] A_reg[NUM_STAGES-1:0];          // Pipeline registers for operand A
    reg [31:0] B_reg[NUM_STAGES-1:0];          // Pipeline registers for operand B
    reg [NUM_STAGES-1:0] cin_reg;              // Pipeline registers for carry-in signals
    reg [31:0] sum_stage[NUM_STAGES-1:0];      // Registers to store partial sums at each stage
    reg [NUM_STAGES-1:0] cout_stage;           // Registers to store carry-out signals at each stage

    always @(posedge clk or posedge rst) begin
        if (rst) begin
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
            cin_reg[0] <= cin;
            {cout_stage[0], sum_stage[0][7:0]} <= A_reg[0][7:0] + B_reg[0][7:0] + cin_reg[0];

            // Stage 2: Process next 8 bits
            {cout_stage[1], sum_stage[1][15:8]} <= A_reg[0][15:8] + B_reg[0][15:8] + cout_stage[0];

            // Stage 3: Process next 8 bits
            {cout_stage[2], sum_stage[2][23:16]} <= A_reg[0][23:16] + B_reg[0][23:16] + cout_stage[1];

            // Stage 4: Process last 8 bits
            {cout_stage[3], sum_stage[3][31:24]} <= A_reg[0][31:24] + B_reg[0][31:24] + cout_stage[2];

            // Combine partial results into final sum
            sum <= {sum_stage[3][31:24], sum_stage[2][23:16], sum_stage[1][15:8], sum_stage[0][7:0]};
            cout <= cout_stage[3];
        end
    end

endmodule
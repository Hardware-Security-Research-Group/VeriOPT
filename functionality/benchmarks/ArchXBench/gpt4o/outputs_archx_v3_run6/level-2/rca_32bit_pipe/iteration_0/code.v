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
    wire [STAGE_WIDTH:0] carry_chain[NUM_STAGES:0]; // Wire to connect carry-out to carry-in of next stage

    // Initial carry chain
    assign carry_chain[0] = cin;

    // Pipeline Stage Logic
    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all pipeline registers
            for (i = 0; i < NUM_STAGES; i = i + 1) begin
                A_reg[i] <= 32'd0;
                B_reg[i] <= 32'd0;
                cin_reg[i] <= 1'b0;
                sum_stage[i] <= 32'd0;
                cout_stage[i] <= 1'b0;
            end
            sum <= 32'd0;
            cout <= 1'b0;
        end else begin
            // Stage 1: Process first 8 bits
            A_reg[0][7:0] <= A[7:0];
            B_reg[0][7:0] <= B[7:0];
            cin_reg[0] <= carry_chain[0];
            {cout_stage[0], sum_stage[0][7:0]} <= A_reg[0][7:0] + B_reg[0][7:0] + cin_reg[0];

            // Subsequent Stages: Process remaining bits
            for (i = 1; i < NUM_STAGES; i = i + 1) begin
                A_reg[i][(i+1)*STAGE_WIDTH-1:i*STAGE_WIDTH] <= A[(i+1)*STAGE_WIDTH-1:i*STAGE_WIDTH];
                B_reg[i][(i+1)*STAGE_WIDTH-1:i*STAGE_WIDTH] <= B[(i+1)*STAGE_WIDTH-1:i*STAGE_WIDTH];
                cin_reg[i] <= carry_chain[i];
                {cout_stage[i], sum_stage[i][(i+1)*STAGE_WIDTH-1:i*STAGE_WIDTH]} <= A_reg[i][(i+1)*STAGE_WIDTH-1:i*STAGE_WIDTH] + B_reg[i][(i+1)*STAGE_WIDTH-1:i*STAGE_WIDTH] + cin_reg[i];
            end

            // Update carry_chain wires
            for (i = 0; i < NUM_STAGES; i = i + 1) begin
                carry_chain[i+1] <= cout_stage[i];
            end

            // Combine partial results into final sum
            sum <= {sum_stage[3][31:24], sum_stage[2][23:16], sum_stage[1][15:8], sum_stage[0][7:0]};
            cout <= cout_stage[NUM_STAGES-1];
        end
    end

endmodule
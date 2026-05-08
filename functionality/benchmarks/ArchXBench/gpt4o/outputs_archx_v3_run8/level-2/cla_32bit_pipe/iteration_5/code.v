module pipelined_cla_32bit(
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input cin,
    output reg [31:0] sum,
    output reg cout
);

    // Parameter Definitions
    localparam STAGE_WIDTH = 8;
    localparam NUM_STAGES = 4;

    // Intermediate signals for propagate and generate
    reg [7:0] P[NUM_STAGES-1:0];
    reg [7:0] G[NUM_STAGES-1:0];

    // Registers for pipeline stages
    reg [7:0] sum_stage[NUM_STAGES-1:0];
    reg [3:0] carry_stage;  // Store carry for each stage

    // Carry-in for each stage
    reg [3:0] carry_in_stage;

    // Reset and pipeline logic
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            // Correct reset logic: Initialize all pipeline registers
            carry_stage <= 4'b0;
            carry_in_stage <= 4'b0;
            sum_stage[0] <= 8'b0;
            sum_stage[1] <= 8'b0;
            sum_stage[2] <= 8'b0;
            sum_stage[3] <= 8'b0;
        end else begin
            // Stage 1: Handle bits [7:0]
            P[0] <= A[7:0] ^ B[7:0];
            G[0] <= A[7:0] & B[7:0];
            carry_in_stage[0] <= cin;
            sum_stage[0] <= P[0] ^ {7'b0, carry_in_stage[0]};
            carry_stage[0] <= G[0][7] | (P[0][7] & carry_in_stage[0]);

            // Stage 2: Handle bits [15:8]
            P[1] <= A[15:8] ^ B[15:8];
            G[1] <= A[15:8] & B[15:8];
            carry_in_stage[1] <= carry_stage[0];  // Correct carry propagation
            sum_stage[1] <= P[1] ^ {7'b0, carry_in_stage[1]};
            carry_stage[1] <= G[1][7] | (P[1][7] & carry_in_stage[1]);

            // Stage 3: Handle bits [23:16]
            P[2] <= A[23:16] ^ B[23:16];
            G[2] <= A[23:16] & B[23:16];
            carry_in_stage[2] <= carry_stage[1];  // Correct carry propagation
            sum_stage[2] <= P[2] ^ {7'b0, carry_in_stage[2]};
            carry_stage[2] <= G[2][7] | (P[2][7] & carry_in_stage[2]);

            // Stage 4: Handle bits [31:24]
            P[3] <= A[31:24] ^ B[31:24];
            G[3] <= A[31:24] & B[31:24];
            carry_in_stage[3] <= carry_stage[2];  // Correct carry propagation
            sum_stage[3] <= P[3] ^ {7'b0, carry_in_stage[3]};
            carry_stage[3] <= G[3][7] | (P[3][7] & carry_in_stage[3]);
        end
    end

    // Combine the results from all stages to form the final sum
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            sum <= 32'b0;
            cout <= 1'b0;
        end else begin
            // Proper concatenation to combine all stage outputs
            sum <= {sum_stage[3], sum_stage[2], sum_stage[1], sum_stage[0]};
            cout <= carry_stage[3];
        end
    end

endmodule
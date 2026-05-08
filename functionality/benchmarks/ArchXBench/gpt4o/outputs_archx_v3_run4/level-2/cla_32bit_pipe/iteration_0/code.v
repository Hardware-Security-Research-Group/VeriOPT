module pipelined_cla_32bit(
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input cin,
    output reg [31:0] sum,
    output reg cout
);

    // Internal wires and registers for the pipeline stages
    reg [7:0] sum_stage1, sum_stage2, sum_stage3, sum_stage4;
    reg carry_stage1, carry_stage2, carry_stage3, carry_stage4;

    // Propagate (P) and Generate (G) signals for each stage
    wire [7:0] P0, G0, P1, G1, P2, G2, P3, G3;

    // Carry signals between stages
    reg [3:0] pipeline_carry;

    // Helper module for 8-bit CLA logic
    module cla_8bit(
        input [7:0] a,
        input [7:0] b,
        input cin,
        output [7:0] sum,
        output cout
    );
        wire [7:0] p, g, c;
        assign p = a ^ b; // Propagate
        assign g = a & b; // Generate
        assign c[0] = cin;
        assign c[1] = g[0] | (p[0] & c[0]);
        assign c[2] = g[1] | (p[1] & c[1]);
        assign c[3] = g[2] | (p[2] & c[2]);
        assign c[4] = g[3] | (p[3] & c[3]);
        assign c[5] = g[4] | (p[4] & c[4]);
        assign c[6] = g[5] | (p[5] & c[5]);
        assign c[7] = g[6] | (p[6] & c[6]);
        assign cout = g[7] | (p[7] & c[7]);
        assign sum = p ^ c; // Sum
    endmodule

    // Stage 1: Process bits 0-7
    cla_8bit stage1 (
        .a(A[7:0]),
        .b(B[7:0]),
        .cin(cin),
        .sum(sum_stage1),
        .cout(carry_stage1)
    );

    // Stage 2: Process bits 8-15
    cla_8bit stage2 (
        .a(A[15:8]),
        .b(B[15:8]),
        .cin(pipeline_carry[0]),
        .sum(sum_stage2),
        .cout(carry_stage2)
    );

    // Stage 3: Process bits 16-23
    cla_8bit stage3 (
        .a(A[23:16]),
        .b(B[23:16]),
        .cin(pipeline_carry[1]),
        .sum(sum_stage3),
        .cout(carry_stage3)
    );

    // Stage 4: Process bits 24-31
    cla_8bit stage4 (
        .a(A[31:24]),
        .b(B[31:24]),
        .cin(pipeline_carry[2]),
        .sum(sum_stage4),
        .cout(carry_stage4)
    );

    // Clock and reset logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all pipeline registers and outputs
            sum <= 32'b0;
            cout <= 1'b0;
            pipeline_carry <= 4'b0;
        end else begin
            // Stage 1 results are fed into pipeline registers
            pipeline_carry[0] <= carry_stage1;
            // Stage 2 results are fed into pipeline registers
            pipeline_carry[1] <= carry_stage2;
            // Stage 3 results are fed into pipeline registers
            pipeline_carry[2] <= carry_stage3;
            // Stage 4 results are the final outputs
            sum <= {sum_stage4, sum_stage3, sum_stage2, sum_stage1};
            cout <= carry_stage4;
        end
    end

endmodule
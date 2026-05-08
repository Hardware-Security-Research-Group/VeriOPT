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

module pipelined_cla_32bit(
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input cin,
    output reg [31:0] sum,
    output reg cout
);

    // Internal wires for partial sums and carry-outs
    wire [7:0] sum_stage1, sum_stage2, sum_stage3, sum_stage4;
    wire carry_stage1, carry_stage2, carry_stage3, carry_stage4;

    // Pipeline registers to store intermediate results and carry signals
    reg [7:0] reg_sum_stage1, reg_sum_stage2, reg_sum_stage3, reg_sum_stage4;
    reg reg_carry_stage1, reg_carry_stage2, reg_carry_stage3, reg_carry_stage4;

    // Stage 1: Process bits 0-7 using cla_8bit module
    cla_8bit stage1 (
        .a(A[7:0]),
        .b(B[7:0]),
        .cin(cin),
        .sum(sum_stage1),
        .cout(carry_stage1)
    );

    // Stage 2: Process bits 8-15 using cla_8bit module
    cla_8bit stage2 (
        .a(A[15:8]),
        .b(B[15:8]),
        .cin(reg_carry_stage1),
        .sum(sum_stage2),
        .cout(carry_stage2)
    );

    // Stage 3: Process bits 16-23 using cla_8bit module
    cla_8bit stage3 (
        .a(A[23:16]),
        .b(B[23:16]),
        .cin(reg_carry_stage2),
        .sum(sum_stage3),
        .cout(carry_stage3)
    );

    // Stage 4: Process bits 24-31 using cla_8bit module
    cla_8bit stage4 (
        .a(A[31:24]),
        .b(B[31:24]),
        .cin(reg_carry_stage3),
        .sum(sum_stage4),
        .cout(carry_stage4)
    );

    // Clock and reset logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all pipeline registers and outputs
            sum <= 32'b0;
            cout <= 1'b0;
            reg_carry_stage1 <= 1'b0;
            reg_carry_stage2 <= 1'b0;
            reg_carry_stage3 <= 1'b0;
            reg_carry_stage4 <= 1'b0;
            reg_sum_stage1 <= 8'b0;
            reg_sum_stage2 <= 8'b0;
            reg_sum_stage3 <= 8'b0;
            reg_sum_stage4 <= 8'b0;
        end else begin
            // Update pipeline registers with intermediate sums and carry
            reg_sum_stage1 <= sum_stage1;
            reg_carry_stage1 <= carry_stage1;
            reg_sum_stage2 <= sum_stage2;
            reg_carry_stage2 <= carry_stage2;
            reg_sum_stage3 <= sum_stage3;
            reg_carry_stage3 <= carry_stage3;
            reg_sum_stage4 <= sum_stage4;
            reg_carry_stage4 <= carry_stage4;
            // Assign final outputs for sum and carry-out
            sum <= {reg_sum_stage4, reg_sum_stage3, reg_sum_stage2, reg_sum_stage1};
            cout <= reg_carry_stage4;
        end
    end

endmodule
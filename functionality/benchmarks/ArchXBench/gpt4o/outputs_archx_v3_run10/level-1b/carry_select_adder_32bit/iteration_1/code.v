// Top-level module for 4-bit adder with multiplexer for carry select
module adder_4bit(
    input [3:0] A,
    input [3:0] B,
    input cin,
    output [3:0] sum,
    output cout
);
    // Internal wire to handle intermediate carry
    wire [3:0] sum0, sum1;
    wire c0, c1;

    // Precompute sums and carries for cin = 0
    assign {c0, sum0} = A + B;
    // Precompute sums and carries for cin = 1
    assign {c1, sum1} = A + B + 1'b1;

    // Select outputs based on cin
    assign sum = cin ? sum1 : sum0;
    assign cout = cin ? c1 : c0;
endmodule

// Main module for 32-bit carry select adder
module carry_select_adder_32bit(
    input [31:0] A,
    input [31:0] B,
    input cin,
    output [31:0] sum,
    output cout
);

// Internal wires for carry signals between blocks
wire [7:0] carry_out;

// Fix: Instantiate 8 instances of 4-bit adders correctly as top-level modules
adder_4bit block0 (.A(A[3:0]), .B(B[3:0]), .cin(cin), .sum(sum[3:0]), .cout(carry_out[0]));
adder_4bit block1 (.A(A[7:4]), .B(B[7:4]), .cin(carry_out[0]), .sum(sum[7:4]), .cout(carry_out[1]));
adder_4bit block2 (.A(A[11:8]), .B(B[11:8]), .cin(carry_out[1]), .sum(sum[11:8]), .cout(carry_out[2]));
adder_4bit block3 (.A(A[15:12]), .B(B[15:12]), .cin(carry_out[2]), .sum(sum[15:12]), .cout(carry_out[3]));
adder_4bit block4 (.A(A[19:16]), .B(B[19:16]), .cin(carry_out[3]), .sum(sum[19:16]), .cout(carry_out[4]));
adder_4bit block5 (.A(A[23:20]), .B(B[23:20]), .cin(carry_out[4]), .sum(sum[23:20]), .cout(carry_out[5]));
adder_4bit block6 (.A(A[27:24]), .B(B[27:24]), .cin(carry_out[5]), .sum(sum[27:24]), .cout(carry_out[6]));
adder_4bit block7 (.A(A[31:28]), .B(B[31:28]), .cin(carry_out[6]), .sum(sum[31:28]), .cout(cout));

endmodule
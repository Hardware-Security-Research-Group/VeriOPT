`timescale 1ns/1ns

// Step 1: Helper module for 4-bit Carry Skip Adder Block
module carry_skip_block (
    input [3:0] A,
    input [3:0] B,
    input cin,
    output [3:0] sum,
    output cout,
    output propagate
);
    // Internal wire for carry
    wire [3:0] carry;

    // Step 3: Ripple carry adder logic for 4-bit block
    assign {carry[3], sum[3]} = A[3] + B[3] + carry[2];
    assign {carry[2], sum[2]} = A[2] + B[2] + carry[1];
    assign {carry[1], sum[1]} = A[1] + B[1] + carry[0];
    assign {carry[0], sum[0]} = A[0] + B[0] + cin;

    // Step 4: Compute propagate signal
    // Propagate is true if all bits generate a carry (A[i] == B[i])
    assign propagate = (A[3] ^ B[3]) & (A[2] ^ B[2]) & (A[1] ^ B[1]) & (A[0] ^ B[0]);

    // Step 5: Determine cout based on propagate condition
    assign cout = propagate ? cin : carry[3];
endmodule

// Step 2: Main module for 32-bit Carry Skip Adder
module carry_skip_adder_32bit(
    input [31:0] A,
    input [31:0] B,
    input cin,
    output [31:0] sum,
    output cout
);
    // Step 1: Define internal signals for propagate and carry
    wire [7:0] propagate;
    wire [8:0] carry;

    // Initial carry input
    assign carry[0] = cin;

    // Step 7: Instantiate and connect eight 4-bit carry skip blocks
    generate
        genvar i;
        for (i = 0; i < 8; i = i + 1) begin : gen_blocks
            carry_skip_block block (
                .A(A[i*4 +: 4]),
                .B(B[i*4 +: 4]),
                .cin(carry[i]),
                .sum(sum[i*4 +: 4]),
                .cout(carry[i+1]),
                .propagate(propagate[i])
            );
        end
    endgenerate

    // Step 6: Final carry-out
    assign cout = carry[8];
endmodule
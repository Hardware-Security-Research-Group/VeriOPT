`timescale 1ns/1ns

// Helper module for 4-bit Ripple Carry Adder
module ripple_carry_adder_4bit (
    input [3:0] A,
    input [3:0] B,
    input cin,
    output [3:0] sum,
    output cout,
    output propagate
);
    wire [3:0] carry;

    // Step 3: 4-bit Ripple Carry Adder Logic
    assign sum[0] = A[0] ^ B[0] ^ cin;
    assign carry[0] = (A[0] & B[0]) | (cin & (A[0] ^ B[0]));

    assign sum[1] = A[1] ^ B[1] ^ carry[0];
    assign carry[1] = (A[1] & B[1]) | (carry[0] & (A[1] ^ B[1]));

    assign sum[2] = A[2] ^ B[2] ^ carry[1];
    assign carry[2] = (A[2] & B[2]) | (carry[1] & (A[2] ^ B[2]));

    assign sum[3] = A[3] ^ B[3] ^ carry[2];
    assign cout = (A[3] & B[3]) | (carry[2] & (A[3] ^ B[3]));

    // Step 4: Propagate Signal Logic
    assign propagate = (sum[0] & sum[1] & sum[2] & sum[3]);

endmodule

// Top-level module for 32-bit Carry Skip Adder
module carry_skip_adder_32bit (
    input [31:0] A,
    input [31:0] B,
    input cin,
    output [31:0] sum,
    output cout
);

    // Step 2: Internal Signal Declaration
    wire [7:0] carry_in;
    wire [7:0] propagate;
    wire [7:0] carry_out;

    assign carry_in[0] = cin; // Initial carry input

    // Step 6: Connect Blocks Together
    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : gen_block
            wire [3:0] block_sum;
            wire block_cout;
            wire block_propagate;

            // Instantiate 4-bit Ripple Carry Adder for each block
            ripple_carry_adder_4bit rca (
                .A(A[i*4+3:i*4]),
                .B(B[i*4+3:i*4]),
                .cin(carry_in[i]),
                .sum(block_sum),
                .cout(block_cout),
                .propagate(block_propagate)
            );

            assign sum[i*4+3:i*4] = block_sum;
            assign propagate[i] = block_propagate;
            assign carry_out[i] = block_cout;

            // Step 5: Carry Skip Logic Implementation
            if (i < 7) begin
                assign carry_in[i+1] = (propagate[i]) ? carry_in[i] : carry_out[i];
            end
        end
    endgenerate

    // Step 7: Output Assignment
    assign cout = carry_out[7];

endmodule
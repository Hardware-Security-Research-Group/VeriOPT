// Verilog code for 32-bit Carry Select Adder with 4-bit Blocks

// Helper module for 4-bit Ripple Carry Adder
module ripple_carry_adder_4bit(
    input [3:0] A,
    input [3:0] B,
    input cin,
    output [3:0] sum,
    output cout
);
    wire c1, c2, c3; // Internal carry wires

    // Fix: Ensure full adder logic is correctly implemented for each bit
    assign {c1, sum[0]} = A[0] + B[0] + cin; // First bit addition
    assign {c2, sum[1]} = A[1] + B[1] + c1;  // Second bit addition
    assign {c3, sum[2]} = A[2] + B[2] + c2;  // Third bit addition
    assign {cout, sum[3]} = A[3] + B[3] + c3; // Fourth bit addition
endmodule

// Main module for Carry Select Adder
module carry_select_adder_32bit(
    input [31:0] A,
    input [31:0] B,
    input cin,
    output [31:0] sum,
    output cout
);
    // Fix: Correctly propagate the carry signals between blocks
    wire [8:0] carry_in; // Carry-in for each block
    wire [7:0] carry_out_block; // Carry-out for each block
    wire [31:0] sum_block[7:0]; // Sum for each block

    // Fix: Initial carry input is correctly set to the input carry
    assign carry_in[0] = cin;

    // Generate blocks for 4-bit adders
    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : block
            // Wires for the two possible sums and carry-outs
            wire [3:0] sum_with_cin0, sum_with_cin1;
            wire carry_out_cin0, carry_out_cin1;

            // Instantiate two 4-bit adders for each block
            ripple_carry_adder_4bit adder_cin0 (
                .A(A[i*4 +: 4]),
                .B(B[i*4 +: 4]),
                .cin(1'b0),
                .sum(sum_with_cin0),
                .cout(carry_out_cin0)
            );

            ripple_carry_adder_4bit adder_cin1 (
                .A(A[i*4 +: 4]),
                .B(B[i*4 +: 4]),
                .cin(1'b1),
                .sum(sum_with_cin1),
                .cout(carry_out_cin1)
            );

            // Fix: Ensure multiplexer logic selects correct sum and carry-out
            assign sum_block[i] = carry_in[i] ? sum_with_cin1 : sum_with_cin0;
            assign carry_out_block[i] = carry_in[i] ? carry_out_cin1 : carry_out_cin0;

            // Fix: Correct connection of carry-out to next block's carry-in
            assign carry_in[i+1] = carry_out_block[i];
        end
    endgenerate

    // Fix: Concatenate all block sums correctly to form the final sum output
    assign sum = {sum_block[7], sum_block[6], sum_block[5], sum_block[4],
                  sum_block[3], sum_block[2], sum_block[1], sum_block[0]};

    // Fix: Ensure final carry-out from the last block is correctly assigned
    assign cout = carry_out_block[7];
endmodule
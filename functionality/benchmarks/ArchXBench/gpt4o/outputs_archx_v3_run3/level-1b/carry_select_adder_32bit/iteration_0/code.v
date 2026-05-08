// Ripple Carry Adder for 4-bit blocks
module ripple_carry_adder_4bit (
    input [3:0] A,
    input [3:0] B,
    input cin,
    output [3:0] sum,
    output cout
);
    wire [3:0] carry;
    
    // Full Adder for each bit
    assign {carry[0], sum[0]} = A[0] + B[0] + cin;
    assign {carry[1], sum[1]} = A[1] + B[1] + carry[0];
    assign {carry[2], sum[2]} = A[2] + B[2] + carry[1];
    assign {cout, sum[3]} = A[3] + B[3] + carry[2];
endmodule

// 32-bit Carry Select Adder using 4-bit blocks
module carry_select_adder_32bit (
    input [31:0] A,
    input [31:0] B,
    input cin,
    output [31:0] sum,
    output cout
);

    parameter BLOCK_SIZE = 4;
    parameter NUM_BLOCKS = 8;

    // Intermediate wires for precomputed sums and carries
    wire [BLOCK_SIZE-1:0] sum_0[NUM_BLOCKS-1:0], sum_1[NUM_BLOCKS-1:0];
    wire carry_0[NUM_BLOCKS-1:0], carry_1[NUM_BLOCKS-1:0];
    wire carry[NUM_BLOCKS:0];

    // Initialize the first carry input
    assign carry[0] = cin;

    // Instantiate ripple carry adders for each block
    genvar i;
    generate
        for (i = 0; i < NUM_BLOCKS; i = i + 1) begin : BLOCKS
            // Slice inputs for the current 4-bit block
            wire [BLOCK_SIZE-1:0] block_A = A[i*BLOCK_SIZE +: BLOCK_SIZE];
            wire [BLOCK_SIZE-1:0] block_B = B[i*BLOCK_SIZE +: BLOCK_SIZE];
            
            // Compute sums and carries for carry-in = 0
            ripple_carry_adder_4bit adder_0 (
                .A(block_A),
                .B(block_B),
                .cin(1'b0),
                .sum(sum_0[i]),
                .cout(carry_0[i])
            );

            // Compute sums and carries for carry-in = 1
            ripple_carry_adder_4bit adder_1 (
                .A(block_A),
                .B(block_B),
                .cin(1'b1),
                .sum(sum_1[i]),
                .cout(carry_1[i])
            );

            // Select the correct sum and carry based on previous carry
            assign sum[i*BLOCK_SIZE +: BLOCK_SIZE] = carry[i] ? sum_1[i] : sum_0[i];
            assign carry[i+1] = carry[i] ? carry_1[i] : carry_0[i];
        end
    endgenerate

    // Final carry-out
    assign cout = carry[NUM_BLOCKS];

endmodule
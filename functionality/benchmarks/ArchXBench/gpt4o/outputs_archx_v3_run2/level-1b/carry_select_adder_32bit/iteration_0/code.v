module carry_select_adder_32bit(
    input [31:0] A,
    input [31:0] B,
    input cin,
    output [31:0] sum,
    output cout
);

// Parameters and Constants
localparam BLOCK_SIZE = 4;  // Size of each block
localparam NUM_BLOCKS = 8;  // Number of 4-bit blocks

// Internal signals
wire [NUM_BLOCKS:0] carry; // Carry signals between blocks
assign carry[0] = cin;     // Initial carry-in is the external cin

// Output sum for each block
wire [BLOCK_SIZE-1:0] sum_block [NUM_BLOCKS-1:0];
wire [NUM_BLOCKS-1:0] cout_block;

// Generate 4-bit blocks
genvar i;
generate
    for (i = 0; i < NUM_BLOCKS; i = i + 1) begin : block
        // Extract 4-bit segments from A and B
        wire [BLOCK_SIZE-1:0] A_block = A[i*BLOCK_SIZE +: BLOCK_SIZE];
        wire [BLOCK_SIZE-1:0] B_block = B[i*BLOCK_SIZE +: BLOCK_SIZE];
        
        // Sum and carry-out for carry-in = 0
        wire [BLOCK_SIZE-1:0] sum0;
        wire carry0;
        ripple_carry_adder #(BLOCK_SIZE) adder0 (
            .A(A_block),
            .B(B_block),
            .cin(1'b0),
            .sum(sum0),
            .cout(carry0)
        );
        
        // Sum and carry-out for carry-in = 1
        wire [BLOCK_SIZE-1:0] sum1;
        wire carry1;
        ripple_carry_adder #(BLOCK_SIZE) adder1 (
            .A(A_block),
            .B(B_block),
            .cin(1'b1),
            .sum(sum1),
            .cout(carry1)
        );
        
        // Multiplexer to select the correct sum and carry-out
        assign sum_block[i] = (carry[i]) ? sum1 : sum0;
        assign carry[i+1] = (carry[i]) ? carry1 : carry0;
    end
endgenerate

// Concatenate all block sums to form the final sum
assign sum = {sum_block[7], sum_block[6], sum_block[5], sum_block[4], sum_block[3], sum_block[2], sum_block[1], sum_block[0]};

// Assign the final carry-out
assign cout = carry[NUM_BLOCKS];

endmodule

// Ripple Carry Adder Module for 4-bit addition
module ripple_carry_adder #(parameter WIDTH = 4) (
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    input cin,
    output [WIDTH-1:0] sum,
    output cout
);

// Internal carry signals
wire [WIDTH:0] carry;
assign carry[0] = cin;

// Full adders for each bit
genvar j;
generate
    for (j = 0; j < WIDTH; j = j + 1) begin : full_adder
        full_adder fa (
            .a(A[j]),
            .b(B[j]),
            .cin(carry[j]),
            .sum(sum[j]),
            .cout(carry[j+1])
        );
    end
endgenerate

// Assign the final carry-out
assign cout = carry[WIDTH];

endmodule

// Full Adder Module
module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);

// Full adder logic
assign sum = a ^ b ^ cin;
assign cout = (a & b) | (b & cin) | (a & cin);

endmodule
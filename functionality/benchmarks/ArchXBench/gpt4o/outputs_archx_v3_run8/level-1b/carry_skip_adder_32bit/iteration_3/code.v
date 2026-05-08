`timescale 1ns/1ps

// Helper module for 4-bit Ripple Carry Adder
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

// Main module for 32-bit Carry Skip Adder
module carry_skip_adder_32bit (
    input [31:0] A,
    input [31:0] B,
    input cin,
    output [31:0] sum,
    output cout
);

    // Parameters
    parameter BLOCK_SIZE = 4;
    parameter NUM_BLOCKS = 8;

    // Internal wires
    wire [NUM_BLOCKS-1:0] propagate;
    wire [NUM_BLOCKS:0] carry;
    wire [31:0] block_sum;
    
    // Initial carry input
    assign carry[0] = cin;

    // Step 2: Generate 4-bit Blocks
    genvar i;
    generate
        for (i = 0; i < NUM_BLOCKS; i = i + 1) begin : carry_skip_blocks
            wire [BLOCK_SIZE-1:0] A_block = A[i*BLOCK_SIZE +: BLOCK_SIZE];
            wire [BLOCK_SIZE-1:0] B_block = B[i*BLOCK_SIZE +: BLOCK_SIZE];
            
            wire block_cout;

            // Instantiate 4-bit Ripple Carry Adder
            ripple_carry_adder_4bit adder (
                .A(A_block),
                .B(B_block),
                .cin(carry[i]),
                .sum(block_sum[i*BLOCK_SIZE +: BLOCK_SIZE]),
                .cout(block_cout)
            );

            // Step 3: Compute Propagate Signal
            // Fix: Corrected propagate logic to use XNOR for proper condition
            assign propagate[i] = &(A_block ~^ B_block);

            // Step 4: Implement Carry Skip Logic
            // Fix: Ensure correct carry propagation between blocks
            // Correct logic to ensure carry is propagated if the propagate condition is true
            assign carry[i+1] = propagate[i] ? carry[i] : block_cout;
        end
    endgenerate

    // Step 5: Assemble the Final Sum and Carry-out
    assign sum = block_sum;
    // Fix: Correctly derive the final carry-out from the overall carry chain
    assign cout = carry[NUM_BLOCKS];

endmodule
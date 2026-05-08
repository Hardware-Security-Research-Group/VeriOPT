// 4-bit Adder Module
module four_bit_adder(
    input [3:0] A,
    input [3:0] B,
    input cin,
    output [3:0] sum,
    output cout
);
    assign {cout, sum} = A + B + cin;
endmodule

// 32-bit Carry Select Adder Module
module carry_select_adder_32bit(
    input [31:0] A,
    input [31:0] B,
    input cin,
    output [31:0] sum,
    output cout
);

    parameter BLOCK_SIZE = 4;
    wire [BLOCK_SIZE-1:0] sum0[7:0], sum1[7:0]; // Sums for each block assuming carry-in 0 and 1
    wire carry_out0[7:0], carry_out1[7:0]; // Carry-outs for each block assuming carry-in 0 and 1
    wire carry_select[8:0]; // FIX: Correct size to hold carry for all blocks including initial carry-in

    // Step 1: Instantiate 4-bit Adders for each block
    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : adder_blocks
            // Substep 1a & 1b: Two instances for each block with carry-in 0 and 1
            four_bit_adder adder0 (
                .A(A[i*BLOCK_SIZE +: BLOCK_SIZE]),
                .B(B[i*BLOCK_SIZE +: BLOCK_SIZE]),
                .cin(1'b0),
                .sum(sum0[i]),
                .cout(carry_out0[i])
            );

            four_bit_adder adder1 (
                .A(A[i*BLOCK_SIZE +: BLOCK_SIZE]),
                .B(B[i*BLOCK_SIZE +: BLOCK_SIZE]),
                .cin(1'b1),
                .sum(sum1[i]),
                .cout(carry_out1[i])
            );
        end
    endgenerate

    // Step 2: Multiplexer Logic for each block
    assign carry_select[0] = cin; // Initial carry-in for the first block
    generate
        for (i = 0; i < 8; i = i + 1) begin : mux_blocks
            // Substep 2a: Select between carry_in 0 and 1 based on previous block's carry
            assign sum[i*BLOCK_SIZE +: BLOCK_SIZE] = (carry_select[i] == 1'b0) ? sum0[i] : sum1[i];
            assign carry_select[i+1] = (carry_select[i] == 1'b0) ? carry_out0[i] : carry_out1[i];
        end
    endgenerate

    // Step 3: Propagate the Carry
    // Substep 3a & 3b: Carry is propagated through carry_select chain

    // Step 4: Final Carry-Out
    // Substep 4a: FIX: Correct the final carry-out assignment
    assign cout = carry_select[8];

endmodule
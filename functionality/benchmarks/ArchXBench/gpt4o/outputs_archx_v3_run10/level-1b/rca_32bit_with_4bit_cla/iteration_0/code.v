// 4-bit Carry Lookahead Adder Module
module cla_4bit(
    input [3:0] A,
    input [3:0] B,
    input cin,
    output [3:0] sum,
    output cout
);
    // Step 3a: Generate and Propagate Signals
    wire [3:0] P, G;
    assign P = A ^ B; // Propagate
    assign G = A & B; // Generate

    // Step 3b: Carry Lookahead Logic
    wire [3:0] C;
    assign C[0] = cin;
    assign C[1] = G[0] | (P[0] & C[0]);
    assign C[2] = G[1] | (P[1] & G[0]) | (P[1] & P[0] & C[0]);
    assign C[3] = G[2] | (P[2] & G[1]) | (P[2] & P[1] & G[0]) | (P[2] & P[1] & P[0] & C[0]);

    // Step 3c: Sum Calculation
    assign sum = P ^ C[3:0];

    // Step 3d: Carry Out
    assign cout = G[3] | (P[3] & C[3]);
endmodule

// 32-bit Ripple Carry Adder with 4-bit CLA Blocks
module rca_32bit_4bit_cla(
    input [31:0] A,
    input [31:0] B,
    input cin,
    output [31:0] sum,
    output cout
);
    // Step 2: Internal Signals for Carry
    wire [8:0] carry;
    assign carry[0] = cin; // Initialize with input carry

    // Step 2: Internal Signals for Sum Segments
    wire [3:0] segment_sum[7:0];

    // Step 4: Instantiate 4-bit CLA Blocks
    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : cla_blocks
            cla_4bit cla(
                .A(A[i*4 +: 4]), // 4-bit segment of A
                .B(B[i*4 +: 4]), // 4-bit segment of B
                .cin(carry[i]),  // Carry-in for the segment
                .sum(segment_sum[i]), // 4-bit sum output
                .cout(carry[i+1])    // Carry-out for the next block
            );
        end
    endgenerate

    // Step 5: Concatenate Sum Segments
    assign sum = {segment_sum[7], segment_sum[6], segment_sum[5], segment_sum[4], 
                  segment_sum[3], segment_sum[2], segment_sum[1], segment_sum[0]};

    // Step 5: Final Carry Out
    assign cout = carry[8];
endmodule
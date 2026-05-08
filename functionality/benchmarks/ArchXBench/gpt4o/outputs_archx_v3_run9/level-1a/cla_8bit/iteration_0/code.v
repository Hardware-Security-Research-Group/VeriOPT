// Define the module for the 8-bit Carry Look-Ahead Adder
module cla_8bit (
    input  [7:0] A,    // 8-bit input operand A
    input  [7:0] B,    // 8-bit input operand B
    input        Cin,  // Carry-in input
    output [7:0] Sum,  // 8-bit output sum
    output       Cout  // Carry-out output
);

    // Internal signals for generate and propagate
    wire [7:0] G;  // Generate signals
    wire [7:0] P;  // Propagate signals
    wire [8:0] C;  // Carry signals

    // Step 2a: Compute generate and propagate signals
    generate
        genvar i;
        for (i = 0; i < 8; i = i + 1) begin : gen_prop
            assign G[i] = A[i] & B[i];   // Generate signal: G[i] = A[i] & B[i]
            assign P[i] = A[i] ^ B[i];   // Propagate signal: P[i] = A[i] ^ B[i]
        end
    endgenerate

    // Step 3a: Initialize the first carry signal with the carry-in
    assign C[0] = Cin;

    // Step 3b: Compute carry signals using carry-lookahead logic
    generate
        for (i = 0; i < 8; i = i + 1) begin : carry_calc
            assign C[i+1] = G[i] | (P[i] & C[i]);  // Carry signal: C[i+1] = G[i] + (P[i] & C[i])
        end
    endgenerate

    // Step 4a: Compute sum for each bit position
    generate
        for (i = 0; i < 8; i = i + 1) begin : sum_calc
            assign Sum[i] = P[i] ^ C[i];  // Sum: Sum[i] = P[i] ^ C[i]
        end
    endgenerate

    // Step 4b: Assign the final carry-out
    assign Cout = C[8];  // Carry-out: Cout = C[8]

endmodule
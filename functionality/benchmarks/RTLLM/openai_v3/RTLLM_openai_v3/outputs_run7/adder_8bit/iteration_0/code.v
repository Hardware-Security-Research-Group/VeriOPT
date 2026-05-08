// Full Adder Module
module full_adder (
    input a,          // Input bit A
    input b,          // Input bit B
    input cin,        // Carry-in input
    output sum,       // Sum output
    output cout       // Carry-out output
);
    // Implement the full adder logic
    assign {cout, sum} = a + b + cin; // Step 3: Bit-level addition
endmodule

// 8-bit Adder Module
module adder_8bit (
    input [7:0] a,    // 8-bit input operand A
    input [7:0] b,    // 8-bit input operand B
    input cin,        // Carry-in input
    output [7:0] sum, // 8-bit sum output
    output cout       // Carry-out output
);
    // Step 2: Internal signal declarations for carry propagation
    wire [6:0] carry; // Internal wires for connecting carry outputs to inputs

    // Step 6: Instantiate 8 full adders and connect inputs to bit-level adders
    full_adder fa0 (a[0], b[0], cin, sum[0], carry[0]); // Bit 0
    full_adder fa1 (a[1], b[1], carry[0], sum[1], carry[1]); // Bit 1
    full_adder fa2 (a[2], b[2], carry[1], sum[2], carry[2]); // Bit 2
    full_adder fa3 (a[3], b[3], carry[2], sum[3], carry[3]); // Bit 3
    full_adder fa4 (a[4], b[4], carry[3], sum[4], carry[4]); // Bit 4
    full_adder fa5 (a[5], b[5], carry[4], sum[5], carry[5]); // Bit 5
    full_adder fa6 (a[6], b[6], carry[5], sum[6], carry[6]); // Bit 6
    full_adder fa7 (a[7], b[7], carry[6], sum[7], cout);     // Bit 7

    // Step 7: Connect outputs (already done through the instantiation above)
    // sum and cout are directly connected to outputs of the last full adder

endmodule
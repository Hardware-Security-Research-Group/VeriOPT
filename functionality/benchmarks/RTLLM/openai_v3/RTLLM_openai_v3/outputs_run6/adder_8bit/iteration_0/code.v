// Full Adder Module
module full_adder (
    input a,           // Single bit input A
    input b,           // Single bit input B
    input cin,         // Carry-in input
    output sum,        // Sum output
    output cout        // Carry-out output
);
    // Full adder logic
    assign sum = a ^ b ^ cin;          // Sum is XOR of A, B, and Cin
    assign cout = (a & b) | (b & cin) | (a & cin); // Cout is (A AND B) OR (B AND Cin) OR (A AND Cin)
endmodule

// 8-bit Adder Module
module adder_8bit (
    input [7:0] a,     // 8-bit input operand A
    input [7:0] b,     // 8-bit input operand B
    input cin,         // Carry-in input
    output [7:0] sum,  // 8-bit sum output
    output cout        // Carry-out output
);

    // Step 3: Wire Declarations
    wire [7:0] carry;  // Internal wires for carry propagation

    // Step 4: Instantiate Full Adders
    // Bit 0
    full_adder fa0 (
        .a(a[0]), 
        .b(b[0]), 
        .cin(cin), 
        .sum(sum[0]), 
        .cout(carry[0])
    );

    // Bit 1
    full_adder fa1 (
        .a(a[1]), 
        .b(b[1]), 
        .cin(carry[0]), 
        .sum(sum[1]), 
        .cout(carry[1])
    );

    // Bit 2
    full_adder fa2 (
        .a(a[2]), 
        .b(b[2]), 
        .cin(carry[1]), 
        .sum(sum[2]), 
        .cout(carry[2])
    );

    // Bit 3
    full_adder fa3 (
        .a(a[3]), 
        .b(b[3]), 
        .cin(carry[2]), 
        .sum(sum[3]), 
        .cout(carry[3])
    );

    // Bit 4
    full_adder fa4 (
        .a(a[4]), 
        .b(b[4]), 
        .cin(carry[3]), 
        .sum(sum[4]), 
        .cout(carry[4])
    );

    // Bit 5
    full_adder fa5 (
        .a(a[5]), 
        .b(b[5]), 
        .cin(carry[4]), 
        .sum(sum[5]), 
        .cout(carry[5])
    );

    // Bit 6
    full_adder fa6 (
        .a(a[6]), 
        .b(b[6]), 
        .cin(carry[5]), 
        .sum(sum[6]), 
        .cout(carry[6])
    );

    // Bit 7
    full_adder fa7 (
        .a(a[7]), 
        .b(b[7]), 
        .cin(carry[6]), 
        .sum(sum[7]), 
        .cout(cout)  // Final carry-out
    );

endmodule
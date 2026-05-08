// Define the 32-bit Ripple Carry Adder module
module rca_32bit (
    input  [31:0] a,     // First 32-bit operand
    input  [31:0] b,     // Second 32-bit operand
    input         cin,   // Carry-in bit
    output [31:0] sum,   // 32-bit sum output
    output        cout   // Carry-out bit
);

    // Step 2: Initialize a wire for carry bits
    wire [32:0] carry;   // Create a wire array to store carry bits
    assign carry[0] = cin; // Initialize the first carry bit with carry-in

    // Step 3: Instantiate 32 full adders using a generate block
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : full_adder_block
            full_adder fa (
                .a(a[i]),        // Connect ith bit of input a
                .b(b[i]),        // Connect ith bit of input b
                .cin(carry[i]),  // Connect carry from previous stage
                .sum(sum[i]),    // Output sum to ith bit of sum
                .cout(carry[i+1])// Output carry to next stage
            );
        end
    endgenerate

    // Step 4: Connect the final carry-out to the cout output
    assign cout = carry[32];

endmodule

// Step 5: Define Full Adder Module
module full_adder (
    input  a,    // Single bit input from operand a
    input  b,    // Single bit input from operand b
    input  cin,  // Carry-in bit
    output sum,  // Sum output
    output cout  // Carry-out bit
);
    // Implementing the sum and carry-out logic
    assign sum = a ^ b ^ cin; // Sum is the XOR of a, b, and cin
    assign cout = (a & b) | (b & cin) | (a & cin); // Carry-out logic
endmodule
// Define a Full Adder module as a helper for the Ripple Carry Adder
module full_adder (
    input  a,       // Single bit from operand A
    input  b,       // Single bit from operand B
    input  cin,     // Carry-in
    output sum,     // Sum output
    output cout     // Carry-out
);
    // Full adder logic
    assign sum  = a ^ b ^ cin;                  // Sum is XOR of a, b, and carry-in
    assign cout = (a & b) | (b & cin) | (a & cin); // Carry-out logic
endmodule

// Define the 32-bit Ripple Carry Adder module
module rca_32bit (
    input  [31:0] a,  // First 32-bit operand
    input  [31:0] b,  // Second 32-bit operand
    input         cin,// Carry-in bit
    output [31:0] sum,// 32-bit sum output
    output        cout// Carry-out bit
);

    // Step 2: Internal Signal Declarations
    wire [32:0] carry; // Intermediate carry wires

    // Step 4: Initial Carry Setup
    assign carry[0] = cin; // Connect initial carry to carry-in

    // Step 5: Full Adder Instantiation Loop
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : adder_block
            full_adder fa (
                .a(a[i]),       // Connect bit i of operand A
                .b(b[i]),       // Connect bit i of operand B
                .cin(carry[i]), // Connect carry-in from the previous stage
                .sum(sum[i]),   // Output sum bit i
                .cout(carry[i+1])// Output carry-out to the next stage
            );
        end
    endgenerate

    // Step 6: Final Carry-out
    assign cout = carry[32]; // Connect the last carry-out to the module's carry-out

endmodule
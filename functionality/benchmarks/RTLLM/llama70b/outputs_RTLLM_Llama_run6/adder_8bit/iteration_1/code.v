// Step 1: Full Adder Module Declaration
module full_adder(
    input a, 
    input b, 
    input cin, 
    output s, 
    output cout
);
    // Implement full adder logic
    assign s = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

// Step 2: 8-bit Adder Module Declaration
module adder_8bit(
    input [7:0] a, 
    input [7:0] b, 
    input cin, 
    output [7:0] sum, 
    output cout
);
    // Step 3: Instantiation of Full Adder Modules
    wire [7:0] carry; // Declare carry wire with 8 bits to fix the out of range error
    assign carry[0] = cin; // Initialize carry chain with cin
    
    // Step 4: Connection of Full Adder Modules
    full_adder fa0(a[0], b[0], carry[0], sum[0], carry[1]); // Least significant bit
    full_adder fa1(a[1], b[1], carry[1], sum[1], carry[2]);
    full_adder fa2(a[2], b[2], carry[2], sum[2], carry[3]);
    full_adder fa3(a[3], b[3], carry[3], sum[3], carry[4]);
    full_adder fa4(a[4], b[4], carry[4], sum[4], carry[5]);
    full_adder fa5(a[5], b[5], carry[5], sum[5], carry[6]);
    full_adder fa6(a[6], b[6], carry[6], sum[6], carry[7]);
    full_adder fa7(a[7], b[7], carry[7], sum[7], cout); // Most significant bit
    
    // Step 5: Output Assignment
    // Cout is already assigned in the most significant bit full adder
endmodule
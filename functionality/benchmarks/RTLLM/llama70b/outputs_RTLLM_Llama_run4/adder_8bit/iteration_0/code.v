// Define a helper module for a full adder
module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    // Step 4: Define the full adder logic
    // Implement the logic for the full adder
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

// Define the main module
module adder_8bit(
    input [7:0] a,
    input [7:0] b,
    input cin,
    output [7:0] sum,
    output cout
);
    // Step 1: Define the module and its ports
    // The module is already defined with its ports

    // Step 2: Implement the bit-level adders
    // Instantiate 8 full adders
    wire [7:0] cout_int;
    
    // Step 3: Connect the bit-level adders
    // Connect the carry-out bit of each full adder to the carry-in bit of the next full adder
    full_adder fa0(a[0], b[0], cin, sum[0], cout_int[0]);
    full_adder fa1(a[1], b[1], cout_int[0], sum[1], cout_int[1]);
    full_adder fa2(a[2], b[2], cout_int[1], sum[2], cout_int[2]);
    full_adder fa3(a[3], b[3], cout_int[2], sum[3], cout_int[3]);
    full_adder fa4(a[4], b[4], cout_int[3], sum[4], cout_int[4]);
    full_adder fa5(a[5], b[5], cout_int[4], sum[5], cout_int[5]);
    full_adder fa6(a[6], b[6], cout_int[5], sum[6], cout_int[6]);
    full_adder fa7(a[7], b[7], cout_int[6], sum[7], cout_int[7]);

    // Step 5: Implement the final carry-out logic
    // The final carry-out bit is the carry-out bit of the most significant bit (MSB) full adder
    assign cout = cout_int[7];
endmodule
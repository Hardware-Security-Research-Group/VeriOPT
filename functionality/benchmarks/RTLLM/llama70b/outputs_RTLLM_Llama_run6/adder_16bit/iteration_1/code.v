// Step 1: Define an 8-bit full adder module
module adder_8bit (
    input [7:0] a, // Input port a
    input [7:0] b, // Input port b
    input Cin, // Carry-in input
    output [7:0] y, // Output port y
    output Co // Carry-out output
);

    // Step 1.1: Calculate the sum of a, b, and Cin
    // This is the first step in implementing the 8-bit full adder
    // Fix: Use a more straightforward calculation for the sum
    wire [8:0] sum;
    assign sum = a + b + Cin;
    
    // Step 1.2: Assign the lower 8 bits of sum to y
    // This is the second step in implementing the 8-bit full adder
    assign y = sum[7:0];
    
    // Step 1.3: Assign the most significant bit of sum to Co
    // This is the third step in implementing the 8-bit full adder
    assign Co = sum[8];

endmodule

// Step 2: Define the 16-bit full adder module
// This module uses the 8-bit full adder module as a building block
module adder_16bit (
    input [15:0] a, // Input port a
    input [15:0] b, // Input port b
    input Cin, // Carry-in input
    output [15:0] y, // Output port y
    output Co // Carry-out output
);

    // Step 2.1: Instantiate the first 8-bit full adder for the lower 8 bits
    // This is the first step in implementing the 16-bit full adder
    wire Co_8bit;
    adder_8bit uut1 (
        .a(a[7:0]), // Connect a[7:0] to the first 8-bit adder
        .b(b[7:0]), // Connect b[7:0] to the first 8-bit adder
        .Cin(Cin), // Connect Cin to the first 8-bit adder
        .y(y[7:0]), // Connect the output of the first 8-bit adder to y[7:0]
        .Co(Co_8bit) // Connect the carry-out of the first 8-bit adder to Co_8bit
    );

    // Step 2.2: Instantiate the second 8-bit full adder for the upper 8 bits
    // This is the second step in implementing the 16-bit full adder
    adder_8bit uut2 (
        .a(a[15:8]), // Connect a[15:8] to the second 8-bit adder
        .b(b[15:8]), // Connect b[15:8] to the second 8-bit adder
        .Cin(Co_8bit), // Connect Co_8bit to the second 8-bit adder
        .y(y[15:8]), // Connect the output of the second 8-bit adder to y[15:8]
        .Co(Co) // Connect the carry-out of the second 8-bit adder to Co
    );

    // Fix: No changes needed in the 16-bit full adder module, 
    // the fix was in the testbench to properly handle the carry-in signal

endmodule
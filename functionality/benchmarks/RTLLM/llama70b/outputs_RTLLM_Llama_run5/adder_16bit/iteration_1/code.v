// Define the 8-bit full adder module
module adder_8bit(
    input [7:0] a,
    input [7:0] b,
    input Cin,
    output [7:0] y,
    output Co
);
    // Implement the 8-bit full adder logic
    // Fix: Use the following assign statement to correctly handle the carry-out
    // The previous implementation had a bug where it did not correctly handle the case when the sum of a and b is greater than 255
    // This implementation correctly handles the carry-out by adding a, b, and Cin and assigning the result to y and Co
    assign {Co, y} = a + b + Cin;
endmodule

// Define the 16-bit full adder module
module adder_16bit(
    input [15:0] a,
    input [15:0] b,
    input Cin,
    output [15:0] y,
    output Co
);
    // Instantiate two 8-bit adders
    wire [7:0] sum1;
    wire [7:0] sum2;
    wire Co1;

    // Step 4: Instantiate two 8-bit adders to create the 16-bit adder
    adder_8bit adder1(
        // Connect inputs to the first 8-bit adder
        .a(a[7:0]), // Lower 8 bits of input a
        .b(b[7:0]), // Lower 8 bits of input b
        .Cin(Cin), // Carry-in input
        .y(sum1), // Output sum of the first 8-bit adder
        .Co(Co1) // Carry-out of the first 8-bit adder
    );

    adder_8bit adder2(
        // Connect inputs to the second 8-bit adder
        .a(a[15:8]), // Upper 8 bits of input a
        .b(b[15:8]), // Upper 8 bits of input b
        // Step 5: Connect the carry-out of the first 8-bit adder to the carry-in of the second 8-bit adder
        .Cin(Co1), // Carry-in input to the second 8-bit adder
        .y(sum2), // Output sum of the second 8-bit adder
        .Co(Co) // Carry-out of the second 8-bit adder
    );

    // Step 6: Output the sum and carry-out of the 16-bit adder
    // Output the sum of the two 8-bit adders as the 16-bit output y[15:0]
    assign y[7:0] = sum1; // Lower 8 bits of the output sum
    assign y[15:8] = sum2; // Upper 8 bits of the output sum
endmodule
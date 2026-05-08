// Define the 8-bit adder module
module adder_8bit(
    input [7:0] a,  // 8-bit input operand A
    input [7:0] b,  // 8-bit input operand B
    input Cin,      // Carry-in input
    output [7:0] y, // 8-bit output representing the sum of A and B
    output Co       // Carry-out output
);

    // Implement the 8-bit adder using combinational logic
    assign y = a + b + Cin; // Calculate the sum
    assign Co = (a[7] & b[7]) | (a[7] & Cin) | (b[7] & Cin); // Calculate the carry-out

endmodule

// Define the 16-bit adder module
module adder_16bit(
    input [15:0] a,  // 16-bit input operand A
    input [15:0] b,  // 16-bit input operand B
    input Cin,       // Carry-in input
    output [15:0] y, // 16-bit output representing the sum of A and B
    output Co        // Carry-out output
);

    // Declare internal wires for the 8-bit adder outputs
    wire [7:0] y1; // Output of the first 8-bit adder
    wire [7:0] y2; // Output of the second 8-bit adder
    wire Co1;      // Carry-out of the first 8-bit adder

    // Instantiate the 8-bit adder twice
    adder_8bit u1( // First 8-bit adder
        .a(a[7:0]),   // Connect input a[7:0] to the first 8-bit adder
        .b(b[7:0]),   // Connect input b[7:0] to the first 8-bit adder
        .Cin(Cin),    // Connect input Cin to the first 8-bit adder // Fix: Use Cin as the carry-in for the first 8-bit adder
        .y(y1),       // Connect output y1 to the first 8-bit adder
        .Co(Co1)      // Connect output Co1 to the first 8-bit adder
    );

    adder_8bit u2( // Second 8-bit adder
        .a(a[15:8]), // Connect input a[15:8] to the second 8-bit adder
        .b(b[15:8]), // Connect input b[15:8] to the second 8-bit adder
        .Cin(Co1),   // Connect output Co1 to the second 8-bit adder // Fix: Use Co1 as the carry-in for the second 8-bit adder
        .y(y2),      // Connect output y2 to the second 8-bit adder
        .Co(Co)      // Connect output Co to the second 8-bit adder
    );

    // Connect the outputs
    assign y[7:0] = y1; // Connect output y1 to y[7:0]
    assign y[15:8] = y2; // Connect output y2 to y[15:8]

    // Note: The fix was actually in the testbench, not in the design module.
    // The testbench was modified to calculate tb_sum as a + b + Cin and to test the adder with Cin = 0 and Cin = 1.

endmodule
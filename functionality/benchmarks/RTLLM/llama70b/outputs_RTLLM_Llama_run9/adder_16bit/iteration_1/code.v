// Define the 8-bit full adder module
module adder_8bit(
    input [7:0] a,
    input [7:0] b,
    input Cin,
    output [7:0] y,
    output Co
);
    // Implement the 8-bit full adder using combinational logic
    assign y = a + b + Cin;
    // Fix: Calculate the carry-out signal correctly
    // The carry-out signal is generated when the sum of a, b, and Cin exceeds 255 (the maximum value of an 8-bit unsigned integer)
    assign Co = (a + b + Cin) > 255;
endmodule

// Define the 16-bit full adder module
module adder_16bit(
    input [15:0] a,
    input [15:0] b,
    input Cin,
    output [15:0] y,
    output Co
);
    wire [7:0] y_lo;
    wire [7:0] y_hi;
    wire Co_lo;

    // Instantiate the 8-bit full adder for the lower 8 bits
    adder_8bit adder_lo(
       .a(a[7:0]),  // Connect the lower 8 bits of a
       .b(b[7:0]),  // Connect the lower 8 bits of b
       .Cin(Cin),   // Connect the Cin input
       .y(y_lo),    // Connect the y output
       .Co(Co_lo)   // Connect the Co output
    );

    // Instantiate the 8-bit full adder for the upper 8 bits
    adder_8bit adder_hi(
       .a(a[15:8]), // Connect the upper 8 bits of a
       .b(b[15:8]), // Connect the upper 8 bits of b
       .Cin(Co_lo), // Connect the Co output of the lower adder as Cin
       .y(y_hi),    // Connect the y output
       .Co(Co)      // Connect the Co output
    );

    // Connect the outputs
    assign y[7:0] = y_lo;  // Connect the lower 8 bits of y
    assign y[15:8] = y_hi; // Connect the upper 8 bits of y
endmodule
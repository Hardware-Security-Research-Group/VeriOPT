// Step 1: Define the module and ports
module adder_16bit(
    input [15:0] a,
    input [15:0] b,
    input Cin,
    output [15:0] y,
    output Co
);

// Step 2: Create a small bit-width adder (8-bit adder)
// Instead of defining the 8-bit adder module inside the 16-bit adder module,
// we define it at the top level as a separate module
// This is done to avoid nested module definition
// We will instantiate this module later

// Step 3: Instantiate the 8-bit adder
// We will instantiate two instances of the 8-bit adder module
// to create the 16-bit adder

// Step 4: Connect the input and output ports
// We will connect the input and output ports of the 16-bit adder module
// to the instantiated 8-bit adders

// Step 5: Implement the 8-bit adder logic
// The logic for the 8-bit adder will be implemented in the separate module

// Instantiating the 8-bit adder module
wire [7:0] y_0;
wire Co_0;
wire [7:0] y_1;
wire Co_1;

// Instantiating the 8-bit adder module for the lower 8 bits
// Step 3: Instantiate the 8-bit adder for the lower 8 bits
adder_8bit adder_8bit_0(
    .a(a[7:0]),
    .b(b[7:0]),
    .Cin(Cin),
    .y(y_0),
    .Co(Co_0)
);

// Instantiating the 8-bit adder module for the upper 8 bits
// Step 3: Instantiate the 8-bit adder for the upper 8 bits
adder_8bit adder_8bit_1(
    .a(a[15:8]),
    .b(b[15:8]),
    .Cin(Co_0),
    .y(y_1),
    .Co(Co)
);

// Step 4: Connect the input and output ports
assign y[7:0] = y_0;
assign y[15:8] = y_1;

endmodule

// Step 2: Create a small bit-width adder (8-bit adder)
// Define the 8-bit adder module at the top level
module adder_8bit(
    input [7:0] a,
    input [7:0] b,
    input Cin,
    output [7:0] y,
    output Co
);
    // Step 5: Implement the 8-bit adder logic
    // Calculate the sum and carry-out for the 8-bit adder
    assign y = a + b + Cin;
    assign Co = (a[7] & b[7]) | (a[7] & Cin) | (b[7] & Cin);
endmodule
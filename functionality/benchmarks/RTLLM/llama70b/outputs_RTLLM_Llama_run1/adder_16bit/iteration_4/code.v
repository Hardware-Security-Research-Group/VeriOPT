// Define the adder_16bit module
module adder_16bit(
    input [15:0] a,
    input [15:0] b,
    input Cin,
    output [15:0] y,
    output Co
);

// Instantiate two 8-bit adders
wire [7:0] y_0;
wire Co_0;
wire [7:0] y_1;
wire Co_1;

// Instantiate the 8-bit adder module for the lower 8 bits
// Step 3: Instantiate the 8-bit adder for the lower 8 bits
adder_8bit adder_8bit_0(
    .a(a[7:0]),
    .b(b[7:0]),
    .Cin(Cin), // Include Cin in the calculation of the sum
    .y(y_0),
    .Co(Co_0)
);

// Instantiate the 8-bit adder module for the upper 8 bits
// Step 3: Instantiate the 8-bit adder for the upper 8 bits
adder_8bit adder_8bit_1(
    .a(a[15:8]),
    .b(b[15:8]),
    .Cin(Co_0), // Use the carry-out from the lower 8-bit adder as the carry-in for the upper 8-bit adder
    .y(y_1),
    .Co(Co_1)
);

// Connect the output ports
// Step 4: Connect the input and output ports
assign y[7:0] = y_0;
assign y[15:8] = y_1;
assign Co = Co_1; // Use the carry-out from the upper 8-bit adder as the final carry-out

endmodule

// Define the adder_8bit module
module adder_8bit(
    input [7:0] a,
    input [7:0] b,
    input Cin,
    output [7:0] y,
    output Co
);
    // Step 5: Implement the 8-bit adder logic
    // Calculate the sum and carry-out for the 8-bit adder
    // The carry-out is generated when the sum of a, b, and Cin exceeds 255 (the maximum value that can be represented by 8 bits)
    assign y = a + b + Cin;
    assign Co = (a + b + Cin) > 8'd255; // Fix: The carry-out is generated when the sum exceeds 255
endmodule
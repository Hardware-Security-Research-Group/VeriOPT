// Step 1: Design a small bit-width adder (8-bit adder)
module adder_8bit(
    input [7:0] a,
    input [7:0] b,
    input Cin,
    output [7:0] y,
    output Co
);
    // Implement the 8-bit adder using combinational logic
    assign {Co, y} = a + b + Cin;
endmodule

// Step 2: Instantiate the 8-bit adder twice in the 16-bit adder module
module adder_16bit(
    input [15:0] a,
    input [15:0] b,
    input Cin,
    output [15:0] y,
    output Co
);
    // Step 3: Connect the input and output ports of the 8-bit adders
    wire [7:0] y_lower;
    wire [7:0] y_upper;
    wire Co_lower;
    wire Co_upper;

    // Instantiate two instances of the 8-bit adder
    // One for the lower 8 bits
    adder_8bit adder_lower(
        // Connect the lower 8 bits of a and b to the a and b ports
        .a(a[7:0]),
        .b(b[7:0]),
        // Connect the Cin port to the Cin port of the first 8-bit adder
        .Cin(Cin),
        // Connect the y port to the lower 8 bits of the y port
        .y(y_lower),
        // Connect the Co port to the Co port of the first 8-bit adder
        .Co(Co_lower)
    );

    // One for the upper 8 bits
    adder_8bit adder_upper(
        // Connect the upper 8 bits of a and b to the a and b ports
        .a(a[15:8]),
        .b(b[15:8]),
        // Connect the Co port of the first 8-bit adder to the Cin port
        .Cin(Co_lower),
        // Connect the y port to the upper 8 bits of the y port
        .y(y_upper),
        // Connect the Co port to the Co port of the second 8-bit adder
        .Co(Co_upper)
    );

    // Step 4: Connect the output ports of the 8-bit adders to the output ports of the 16-bit adder
    // Connect the y port of the first 8-bit adder to the lower 8 bits of the y port
    assign y[7:0] = y_lower;
    // Connect the y port of the second 8-bit adder to the upper 8 bits of the y port
    assign y[15:8] = y_upper;
    // Connect the Co port of the second 8-bit adder to the Co port
    assign Co = Co_upper;
endmodule
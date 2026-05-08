// Step 1: Define the 8-bit adder module
module adder_8bit(
    input [7:0] a,
    input [7:0] b,
    input Cin,
    output [7:0] y,
    output Co
);
    // Step 5: Implement the 8-bit adder logic
    assign {Co, y} = a + b + Cin;
endmodule

// Step 2: Define the 16-bit adder module
module adder_16bit(
    input [15:0] a,
    input [15:0] b,
    input Cin,
    output [15:0] y,
    output Co
);
    // Step 3: Instantiate the 8-bit adder module twice
    wire [7:0] y1;
    wire Co1;
    wire [7:0] y2;

    // First instance of adder_8bit
    adder_8bit uut1(
        // Step 3a: Connect the input ports to the first instance
        .a(a[7:0]),
        .b(b[7:0]),
        .Cin(Cin),
        .y(y1),
        .Co(Co1)
    );

    // Second instance of adder_8bit
    adder_8bit uut2(
        // Step 3b: Connect the input ports to the second instance
        .a(a[15:8]),
        .b(b[15:8]),
        .Cin(Co1),
        .y(y2),
        .Co(Co)
    );

    // Step 4: Connect the output ports
    assign y[7:0] = y1;
    assign y[15:8] = y2;
endmodule
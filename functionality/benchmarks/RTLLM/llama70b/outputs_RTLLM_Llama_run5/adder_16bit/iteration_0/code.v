// Define the 8-bit full adder module
module adder_8bit(
    input [7:0] a,
    input [7:0] b,
    input Cin,
    output [7:0] y,
    output Co
);
    // Step 3: Implement the 8-bit full adder logic
    // Using bitwise operations to perform full adder logic
    assign y = a + b + Cin;
    assign Co = (a[7] && b[7]) || (a[7] && Cin) || (b[7] && Cin);
endmodule

// Define the 16-bit full adder module
module adder_16bit(
    input [15:0] a,
    input [15:0] b,
    input Cin,
    output [15:0] y,
    output Co
);
    // Step 4: Instantiate two 8-bit adders to create the 16-bit adder
    wire [7:0] sum1;
    wire [7:0] sum2;
    wire Co1;

    // Instantiate two 8-bit adders
    // Step 5: Connect the carry-out of the first 8-bit adder to the carry-in of the second 8-bit adder
    adder_8bit adder1(
        // Connect inputs to the first 8-bit adder
        .a(a[7:0]),
        .b(b[7:0]),
        .Cin(Cin),
        .y(sum1),
        .Co(Co1)
    );

    adder_8bit adder2(
        // Connect inputs to the second 8-bit adder
        .a(a[15:8]),
        .b(b[15:8]),
        // Connect the carry-out of the first 8-bit adder to the carry-in of the second 8-bit adder
        .Cin(Co1),
        .y(sum2),
        .Co(Co)
    );

    // Step 6: Output the sum and carry-out of the 16-bit adder
    // Output the sum of the two 8-bit adders as the 16-bit output y[15:0]
    assign y[7:0] = sum1;
    assign y[15:8] = sum2;
endmodule
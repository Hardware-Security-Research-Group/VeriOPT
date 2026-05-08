// Define the 8-bit adder module
module adder_8bit (
    input [7:0] a,       // 8-bit input operand A
    input [7:0] b,       // 8-bit input operand B
    input Cin,           // Carry-in input
    output [7:0] sum,    // 8-bit output sum
    output Co            // Carry-out output
);
    // Perform 8-bit addition with carry-in
    assign {Co, sum} = a + b + Cin;
endmodule

// Define the 16-bit adder module
module adder_16bit (
    input [15:0] a,      // 16-bit input operand A
    input [15:0] b,      // 16-bit input operand B
    input Cin,           // Carry-in input
    output [15:0] y,     // 16-bit output sum
    output Co            // Carry-out output
);
    wire carry_out_lower; // Intermediate carry-out from the lower 8-bit adder

    // Instantiate the lower 8-bit adder
    adder_8bit adder_lower (
        .a(a[7:0]),          // Connect lower 8 bits of A
        .b(b[7:0]),          // Connect lower 8 bits of B
        .Cin(Cin),           // Connect carry-in to the lower 8-bit adder
        .sum(y[7:0]),        // Connect lower 8 bits of the sum to the output
        .Co(carry_out_lower) // Capture carry-out from the lower 8-bit adder
    );

    // Instantiate the upper 8-bit adder
    adder_8bit adder_upper (
        .a(a[15:8]),         // Connect upper 8 bits of A
        .b(b[15:8]),         // Connect upper 8 bits of B
        .Cin(carry_out_lower), // Use carry-out from the lower adder as carry-in
        .sum(y[15:8]),       // Connect upper 8 bits of the sum to the output
        .Co(Co)              // Capture final carry-out from the upper 8-bit adder
    );
endmodule
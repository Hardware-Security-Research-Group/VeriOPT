// Step 2: Design an 8-bit Adder Submodule
module adder_8bit(
    input [7:0] a,    // 8-bit input operand A
    input [7:0] b,    // 8-bit input operand B
    input Cin,        // Carry-in input
    output [7:0] sum, // 8-bit sum output
    output Co         // Carry-out output
);
    assign {Co, sum} = a + b + Cin; // Perform 8-bit addition with carry-in
endmodule

// Step 1: Declare the 16-bit Adder Module
module adder_16bit(
    input [15:0] a,   // 16-bit input operand A
    input [15:0] b,   // 16-bit input operand B
    input Cin,        // Carry-in input
    output [15:0] y,  // 16-bit sum output
    output Co         // Carry-out output
);

    // Internal wires to connect the two 8-bit adders
    wire [7:0] sum_lower; // Sum of the lower 8 bits
    wire [7:0] sum_upper; // Sum of the upper 8 bits
    wire carry_out_lower; // Carry-out from the lower 8-bit adder

    // Step 3: Instantiate the First 8-bit Adder for Lower 8 Bits
    adder_8bit adder_lower (
        .a(a[7:0]),
        .b(b[7:0]),
        .Cin(Cin),
        .sum(sum_lower),
        .Co(carry_out_lower)
    );

    // Step 3: Instantiate the Second 8-bit Adder for Upper 8 Bits
    adder_8bit adder_upper (
        .a(a[15:8]),
        .b(b[15:8]),
        .Cin(carry_out_lower), // Use carry-out from lower adder as carry-in
        .sum(sum_upper),
        .Co(Co)               // Final carry-out of the 16-bit adder
    );

    // Step 4: Connect the Outputs
    assign y = {sum_upper, sum_lower}; // Combine the results of both adders

endmodule
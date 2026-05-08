// Step 1: Define the 8-bit Adder Submodule
module adder_8bit (
    input [7:0] a,       // 8-bit input operand A
    input [7:0] b,       // 8-bit input operand B
    input Cin,           // Carry-in input
    output [7:0] sum,    // 8-bit output sum
    output Co            // Carry-out output
);
    // Step 2: Implement the Logic for the 8-bit Adder
    assign {Co, sum} = a + b + Cin;  // Use the '+' operator for addition
endmodule

// Step 3: Define the 16-bit Adder Top Module
module adder_16bit (
    input [15:0] a,      // 16-bit input operand A
    input [15:0] b,      // 16-bit input operand B
    input Cin,           // Carry-in input
    output [15:0] y,     // 16-bit output sum
    output Co            // Carry-out output
);
    // Internal wires to connect the two 8-bit adders
    wire [7:0] sum_lower;   // Lower 8 bits of the sum
    wire [7:0] sum_upper;   // Upper 8 bits of the sum
    wire carry_lower;       // Carry-out from the lower 8-bit adder

    // Step 4: Instantiate Two 8-bit Adders

    // First 8-bit adder for lower bits
    adder_8bit adder_lower (
        .a(a[7:0]), 
        .b(b[7:0]), 
        .Cin(Cin), 
        .sum(sum_lower), 
        .Co(carry_lower)
    );

    // Second 8-bit adder for upper bits
    adder_8bit adder_upper (
        .a(a[15:8]), 
        .b(b[15:8]), 
        .Cin(carry_lower),  // Connect carry-out of lower adder to carry-in of upper adder
        .sum(sum_upper), 
        .Co(Co)
    );

    // Step 5: Connect Inputs and Outputs

    // Combine lower and upper sums to form the final output
    assign y = {sum_upper, sum_lower};

endmodule
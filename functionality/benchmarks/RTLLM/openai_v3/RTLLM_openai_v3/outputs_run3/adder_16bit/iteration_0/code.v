// Step 1: Define the submodule for 8-bit adder
module adder_8bit (
    input [7:0] a,     // 8-bit input operand A
    input [7:0] b,     // 8-bit input operand B
    input Cin,         // Carry-in input
    output [7:0] y,    // 8-bit output representing the sum
    output Co          // Carry-out output
);
    // Step 2: Implement the logic for 8-bit adder
    assign {Co, y} = a + b + Cin; // Perform addition and capture carry-out
endmodule

// Step 3: Define the top-level module `adder_16bit`
module adder_16bit (
    input [15:0] a,    // 16-bit input operand A
    input [15:0] b,    // 16-bit input operand B
    input Cin,         // Carry-in input
    output [15:0] y,   // 16-bit output representing the sum
    output Co          // Carry-out output
);

    // Step 4: Instantiate two 8-bit adders
    wire Co1; // Intermediate carry-out from first 8-bit adder

    // Instantiate the first 8-bit adder for lower 8 bits
    adder_8bit adder_lower (
        .a(a[7:0]), 
        .b(b[7:0]), 
        .Cin(Cin), 
        .y(y[7:0]), 
        .Co(Co1) // Capture the carry-out
    );

    // Instantiate the second 8-bit adder for upper 8 bits
    adder_8bit adder_upper (
        .a(a[15:8]), 
        .b(b[15:8]), 
        .Cin(Co1),  // Use carry-out from lower adder as carry-in
        .y(y[15:8]), 
        .Co(Co) // Capture the final carry-out
    );

    // Step 5: Connect Outputs
    // The outputs are already connected through the instantiation
endmodule
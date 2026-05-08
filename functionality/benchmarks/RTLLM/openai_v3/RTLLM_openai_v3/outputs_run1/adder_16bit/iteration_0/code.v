// Step 1: Define the 8-bit Adder Module
module adder_8bit(
    input [7:0] a,        // 8-bit input operand A
    input [7:0] b,        // 8-bit input operand B
    input Cin,            // Carry-in input
    output [7:0] y,       // 8-bit output sum
    output Co             // Carry-out output
);
    // Step 2: Implement the Logic for the 8-bit Adder
    assign {Co, y} = a + b + Cin;  // Perform 8-bit addition with carry-in
endmodule

// Step 3: Define the 16-bit Adder Module
module adder_16bit(
    input [15:0] a,       // 16-bit input operand A
    input [15:0] b,       // 16-bit input operand B
    input Cin,            // Carry-in input
    output [15:0] y,      // 16-bit output sum
    output Co             // Carry-out output
);

    // Internal wire to connect carry-out from lower 8 bits to carry-in of upper 8 bits
    wire carry1;

    // Step 4: Instantiate Two 8-bit Adders

    // First instance of adder_8bit: Handles lower 8 bits
    adder_8bit lower_adder (
        .a(a[7:0]),       // Lower 8 bits of operand A
        .b(b[7:0]),       // Lower 8 bits of operand B
        .Cin(Cin),        // Initial carry-in
        .y(y[7:0]),       // Lower 8 bits of the sum
        .Co(carry1)       // Carry-out to be used as carry-in for the next 8 bits
    );

    // Second instance of adder_8bit: Handles upper 8 bits
    adder_8bit upper_adder (
        .a(a[15:8]),      // Upper 8 bits of operand A
        .b(b[15:8]),      // Upper 8 bits of operand B
        .Cin(carry1),     // Carry-in from lower 8 bits
        .y(y[15:8]),      // Upper 8 bits of the sum
        .Co(Co)           // Final carry-out
    );

    // Step 5: Connect the Outputs
    // The outputs are already connected through the instances and concatenations above

endmodule
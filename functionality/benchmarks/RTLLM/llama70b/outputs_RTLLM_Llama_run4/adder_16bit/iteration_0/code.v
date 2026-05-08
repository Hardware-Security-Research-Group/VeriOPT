// Step 1: Define the 8-bit adder module
module adder_8bit(
    input [7:0] a,  // Input port a
    input [7:0] b,  // Input port b
    input Cin,      // Carry-in input
    output [7:0] y, // Output port y
    output Co       // Carry-out output
);
    // Step 3: Implement the 8-bit adder logic
    // Using bitwise addition logic to add the two 8-bit inputs bit by bit
    assign {Co, y} = a + b + Cin;
endmodule

// Step 1: Define the 16-bit adder module
module adder_16bit(
    input [15:0] a,  // Input port a
    input [15:0] b,  // Input port b
    input Cin,       // Carry-in input
    output [15:0] y, // Output port y
    output Co        // Carry-out output
);
    // Step 4: Instantiate the 8-bit adder in the 16-bit adder module
    // Instantiate two 8-bit adder modules
    wire C1; // Wire for carry-out from the first 8-bit adder instance
    
    // First instance for the lower 8 bits
    adder_8bit u1(
        .a(a[7:0]),   // Lower 8 bits of a
        .b(b[7:0]),   // Lower 8 bits of b
        .Cin(Cin),    // Carry-in input
        .y(y[7:0]),   // Lower 8 bits of y
        .Co(C1)       // Carry-out to the next instance
    );
    
    // Second instance for the upper 8 bits
    adder_8bit u2(
        .a(a[15:8]),  // Upper 8 bits of a
        .b(b[15:8]),  // Upper 8 bits of b
        .Cin(C1),     // Carry-in from the previous instance
        .y(y[15:8]),  // Upper 8 bits of y
        .Co(Co)       // Final carry-out
    );
    // Step 5: Connect the outputs
    // The outputs are already connected through the instantiation of the 8-bit adder modules
endmodule
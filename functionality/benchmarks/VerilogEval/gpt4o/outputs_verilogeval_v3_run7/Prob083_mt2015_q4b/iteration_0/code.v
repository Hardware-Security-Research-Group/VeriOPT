module TopModule(
    input x,
    input y,
    output z
);

// Step 1: Declare the module TopModule with inputs x, y and output z
// Step 2: Implement the logic for z based on the provided waveform
// Step 2a: If x == 0 and y == 0, then z = 1
// Step 2b: If x == 1 and y == 0, then z = 0
// Step 2c: If x == 0 and y == 1, then z = 0
// Step 2d: If x == 1 and y == 1, then z = 1

// Step 3: Use an assign statement to define the logic for z
assign z = (~x & ~y) | (x & y);

endmodule
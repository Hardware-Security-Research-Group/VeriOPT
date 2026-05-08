module TopModule(
    input  p1a,
    input  p1b,
    input  p1c,
    input  p1d,
    input  p1e,
    input  p1f,
    input  p2a,
    input  p2b,
    input  p2c,
    input  p2d,
    output p1y,
    output p2y
);

// Step 1: Define the module interface
// (Already done in the module declaration above)

// Step 2: Implement the AND gates for p1y
// Create two 3-input AND gates:
wire and1_p1y; // AND gate for p1a, p1b, and p1c
wire and2_p1y; // AND gate for p1d, p1e, and p1f
assign and1_p1y = p1a & p1b & p1c; // Implement the first AND gate
assign and2_p1y = p1d & p1e & p1f; // Implement the second AND gate

// Step 3: Implement the OR gate for p1y
// Use an OR gate to combine the outputs of the two AND gates
assign p1y = and1_p1y | and2_p1y; // Implement the OR gate for p1y

// Step 4: Implement the AND gates for p2y
// Create two 2-input AND gates:
wire and1_p2y; // AND gate for p2a and p2b
wire and2_p2y; // AND gate for p2c and p2d
assign and1_p2y = p2a & p2b; // Implement the first AND gate
assign and2_p2y = p2c & p2d; // Implement the second AND gate

// Step 5: Implement the OR gate for p2y
// Use an OR gate to combine the outputs of the two AND gates
assign p2y = and1_p2y | and2_p2y; // Implement the OR gate for p2y

endmodule
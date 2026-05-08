// Step 1: Declare the module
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

// Step 2: Implement the AND gates
// Implement 3-input AND gate for p1a, p1b, and p1c
wire and1_p1;
assign and1_p1 = p1a & p1b & p1c; // Step 2: Implement the first 3-input AND gate

// Implement 3-input AND gate for p1d, p1e, and p1f
wire and2_p1;
assign and2_p1 = p1d & p1e & p1f; // Step 2: Implement the second 3-input AND gate

// Implement 2-input AND gate for p2a and p2b
wire and1_p2;
assign and1_p2 = p2a & p2b; // Step 2: Implement the first 2-input AND gate

// Implement 2-input AND gate for p2c and p2d
wire and2_p2;
assign and2_p2 = p2c & p2d; // Step 2: Implement the second 2-input AND gate

// Step 3: Implement the OR gates
// Implement OR gate to combine the outputs of the two 3-input AND gates for p1y
assign p1y = and1_p1 | and2_p1; // Step 3: Implement the OR gate for p1y

// Implement OR gate to combine the outputs of the two 2-input AND gates for p2y
assign p2y = and1_p2 | and2_p2; // Step 3: Implement the OR gate for p2y

// Step 4: Assign output signals (already done in Step 3)

endmodule
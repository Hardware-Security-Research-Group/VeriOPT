// Step 1: Define the module and its ports
module TopModule(
    input p1a,
    input p1b,
    input p1c,
    input p1d,
    input p1e,
    input p1f,
    input p2a,
    input p2b,
    input p2c,
    input p2d,
    output p1y,
    output p2y
);

// Step 2: Determine the internal signals
// For p1y, two 3-input AND gates are required
wire and1;  // Internal signal for the first AND gate
wire and2;  // Internal signal for the second AND gate

// For p2y, two 2-input AND gates are required
wire and3;  // Internal signal for the third AND gate
wire and4;  // Internal signal for the fourth AND gate

// Step 3: Implement the AND gates
// For p1y, and1 is the AND of p1a, p1b, and p1c
assign and1 = p1a & p1b & p1c;  // Implementing the first AND gate
// For p1y, and2 is the AND of p1d, p1e, and p1f
assign and2 = p1d & p1e & p1f;  // Implementing the second AND gate

// For p2y, and3 is the AND of p2a and p2b
assign and3 = p2a & p2b;  // Implementing the third AND gate
// For p2y, and4 is the AND of p2c and p2d
assign and4 = p2c & p2d;  // Implementing the fourth AND gate

// Step 4: Implement the OR gates
// For p1y, it is the OR of and1 and and2
assign p1y = and1 | and2;  // Implementing the OR gate for p1y
// For p2y, it is the OR of and3 and and4
assign p2y = and3 | and4;  // Implementing the OR gate for p2y

endmodule
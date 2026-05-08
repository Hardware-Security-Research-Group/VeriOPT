// Step 1: Define the module interface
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

// Step 2: Define the internal signals
wire and1, and2, and3, and4;

// Step 3: Implement the AND gates
// and1 should be the AND of p1a, p1b, and p1c
assign and1 = p1a & p1b & p1c; // Step 3: Implement and1
// and2 should be the AND of p1d, p1e, and p1f
assign and2 = p1d & p1e & p1f; // Step 3: Implement and2
// and3 should be the AND of p2a and p2b
assign and3 = p2a & p2b; // Step 3: Implement and3
// and4 should be the AND of p2c and p2d
assign and4 = p2c & p2d; // Step 3: Implement and4

// Step 4: Implement the OR gates
// p1y should be the OR of and1 and and2
assign p1y = and1 | and2; // Step 4: Implement p1y
// p2y should be the OR of and3 and and4
assign p2y = and3 | and4; // Step 4: Implement p2y

endmodule
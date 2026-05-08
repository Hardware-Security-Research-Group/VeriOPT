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

// Step 1: Define the module interface
// The module interface is defined above with the specified input and output ports

// Step 2: Define internal wires for intermediate signals
// Define four internal wires to hold the output of each AND gate
wire and1; // output of the 3-input AND gate for p1a, p1b, and p1c
wire and2; // output of the 3-input AND gate for p1d, p1e, and p1f
wire and3; // output of the 2-input AND gate for p2a and p2b
wire and4; // output of the 2-input AND gate for p2c and p2d

// Step 3: Implement the AND gates
// Use the assign statement to drive each internal wire with the output of the corresponding AND gate
assign and1 = p1a && p1b && p1c; // 3-input AND gate for p1a, p1b, and p1c
assign and2 = p1d && p1e && p1f; // 3-input AND gate for p1d, p1e, and p1f
assign and3 = p2a && p2b; // 2-input AND gate for p2a and p2b
assign and4 = p2c && p2d; // 2-input AND gate for p2c and p2d

// Step 4: Implement the OR gates
// Use the assign statement to drive the output ports with the OR of the corresponding AND gates
assign p1y = and1 || and2; // OR of the two 3-input AND gates
assign p2y = and3 || and4; // OR of the two 2-input AND gates

endmodule
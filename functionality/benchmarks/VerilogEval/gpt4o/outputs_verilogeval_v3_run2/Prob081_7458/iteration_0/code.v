module TopModule (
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

// Step 2: Declare internal wires for intermediate signals from AND gates
wire and1_out; // Output of first 3-input AND gate
wire and2_out; // Output of second 3-input AND gate
wire and3_out; // Output of first 2-input AND gate
wire and4_out; // Output of second 2-input AND gate

// Step 3: Implement AND gates using assign statements
assign and1_out = p1a & p1b & p1c; // AND gate for p1a, p1b, p1c
assign and2_out = p1d & p1e & p1f; // AND gate for p1d, p1e, p1f
assign and3_out = p2a & p2b;       // AND gate for p2a, p2b
assign and4_out = p2c & p2d;       // AND gate for p2c, p2d

// Step 4: Implement OR gates using assign statements
assign p1y = and1_out | and2_out;  // OR gate for the outputs of the first two AND gates
assign p2y = and3_out | and4_out;  // OR gate for the outputs of the last two AND gates

endmodule
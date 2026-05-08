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

// Step 2: Implement the internal AND gates
// Implement the 3-input AND gate that ANDs p1a, p1b, and p1c
wire and1 = p1a & p1b & p1c; // Implementing the first 3-input AND gate
// Implement the 3-input AND gate that ANDs p1d, p1e, and p1f
wire and2 = p1d & p1e & p1f; // Implementing the second 3-input AND gate
// Implement the 2-input AND gate that ANDs p2a and p2b
wire and3 = p2a & p2b; // Implementing the first 2-input AND gate
// Implement the 2-input AND gate that ANDs p2c and p2d
wire and4 = p2c & p2d; // Implementing the second 2-input AND gate

// Step 3: Implement the OR gates
// Implement the OR gate that ORs the outputs of the two 3-input AND gates
assign p1y = and1 | and2; // Implementing the first OR gate
// Implement the OR gate that ORs the outputs of the two 2-input AND gates
assign p2y = and3 | and4; // Implementing the second OR gate

endmodule
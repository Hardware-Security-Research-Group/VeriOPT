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

// Step 2: Implement the AND gates for p1y
wire and1_p1y, and2_p1y; // wires to store the output of each AND gate
// Step 2a: One that ANDs p1a, p1b, and p1c
assign and1_p1y = p1a & p1b & p1c; // implement the first AND gate
// Step 2b: One that ANDs p1d, p1e, and p1f
assign and2_p1y = p1d & p1e & p1f; // implement the second AND gate

// Step 3: Implement the OR gate for p1y
// assign the output of the OR gate to p1y
assign p1y = and1_p1y | and2_p1y; // implement the OR gate

// Step 4: Implement the AND gates for p2y
wire and1_p2y, and2_p2y; // wires to store the output of each AND gate
// Step 4a: One that ANDs p2a and p2b
assign and1_p2y = p2a & p2b; // implement the first AND gate
// Step 4b: One that ANDs p2c and p2d
assign and2_p2y = p2c & p2d; // implement the second AND gate

// Step 5: Implement the OR gate for p2y
// assign the output of the OR gate to p2y
assign p2y = and1_p2y | and2_p2y; // implement the OR gate

endmodule
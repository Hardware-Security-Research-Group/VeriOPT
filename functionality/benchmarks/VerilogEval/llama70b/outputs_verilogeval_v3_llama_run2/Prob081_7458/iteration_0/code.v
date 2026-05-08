// Step 1: Define the Module Interface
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

// Step 2: Implement the AND Gates
// Declare internal wires to hold the output of each AND gate
wire and_gate_1;
wire and_gate_2;
wire and_gate_3;
wire and_gate_4;

// Implement the AND gates
assign and_gate_1 = p1a & p1b & p1c; // AND gate 1: p1a, p1b, and p1c
assign and_gate_2 = p1d & p1e & p1f; // AND gate 2: p1d, p1e, and p1f
assign and_gate_3 = p2a & p2b; // AND gate 3: p2a and p2b
assign and_gate_4 = p2c & p2d; // AND gate 4: p2c and p2d

// Step 3: Implement the OR Gates
// Implement two OR gates
assign p1y = and_gate_1 | and_gate_2; // OR gate 1: output of AND gate 1 and AND gate 2 (for p1y)
assign p2y = and_gate_3 | and_gate_4; // OR gate 2: output of AND gate 3 and AND gate 4 (for p2y)

// Step 4: Connect the Outputs
// The outputs are already connected in the previous step

// Step 5: Write the Verilog Code
// The Verilog code is implemented above

endmodule
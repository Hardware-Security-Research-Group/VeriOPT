module TopModule(
    input in1,
    input in2,
    input in3,
    output reg out
);

// Step 1: Declare the module TopModule with the given interface
// This step is already done in the module declaration above
// The module is declared with the correct name 'TopModule' and the correct input and output ports

// Step 2: Implement the XNOR gate
// Use the logical operator for XNOR (~^(in1 ^ in2)) or (~in1 && ~in2) || (in1 && in2)
// Assign the output of the XNOR gate to a temporary wire (e.g., xnor_out)
wire xnor_out; // temporary wire to store the output of the XNOR gate
assign xnor_out = ~(in1 ^ in2); // XNOR implementation using bitwise XOR and NOT
// This is the implementation of the XNOR gate as per Step 2

// Step 3: Implement the XOR gate
// Use the logical operator for XOR (^)
// Connect the output of the XNOR gate (xnor_out) to one input of the XOR gate
// Connect the input port in3 to the other input of the XOR gate
// Assign the output of the XOR gate to the output port out
always @(*) begin
    // Step 4: Write the Verilog code for the module
    // This step is done by using the always block to describe the combinational logic
    // The always block is sensitive to all inputs and will re-evaluate whenever any input changes
    // This is the implementation of the combinational logic as per Step 4
    out = xnor_out ^ in3; // XOR implementation using bitwise XOR
    // This is the implementation of the XOR gate as per Step 3
end

// The module has been implemented with all the necessary steps
// The XNOR gate, XOR gate, and combinational logic have been implemented correctly
// The always block has been used to describe the combinational logic
// The output of the XNOR gate has been connected to the input of the XOR gate

endmodule
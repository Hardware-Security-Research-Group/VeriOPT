`timescale 1ns/1ns

// Step 1: Declare the module TopModule with input and output ports
module TopModule(
    input a,  // Input port a
    input b,  // Input port b
    output out // Output port out
);

// Step 2: Implement the logic for the XNOR gate
// Use a simple logical expression to implement the XNOR operation
// The XNOR operation is equivalent to !(a ^ b)
always @(*) begin
    // Step 2: Implement the XNOR operation
    out = ~(a ^ b); // Assign the result of the XNOR operation to the output port out
end

// Step 3: Assign the result of the XNOR operation to the output port out
// This is already done in the always block above

endmodule
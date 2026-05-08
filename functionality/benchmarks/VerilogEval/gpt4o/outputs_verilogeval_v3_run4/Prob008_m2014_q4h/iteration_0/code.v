// Step 1: Declare the module named 'TopModule'
module TopModule (
    input wire in,      // Step 2: Declare the 1-bit input port
    output wire out     // Step 2: Declare the 1-bit output port
);

// Step 3: Implement combinational logic to assign input to output
assign out = in; // Assign the value of 'in' directly to 'out'

endmodule
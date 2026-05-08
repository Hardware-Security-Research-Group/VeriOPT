module TopModule (
    input wire in,  // Step 1: Declare the input port
    output wire out // Step 1: Declare the output port
);

// Step 2: Continuous Assignment
// Use a continuous assignment to connect the input 'in' to the output 'out'
assign out = in;

endmodule
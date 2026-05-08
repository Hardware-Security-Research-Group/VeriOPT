// Implementation of TopModule

module TopModule(
    input in,        // Step 1: Declare input port 'in'
    output out       // Step 1: Declare output port 'out'
);

// Step 2: Combinational Logic
// Use an assign statement to connect the input 'in' directly to the output 'out'
assign out = in;

endmodule
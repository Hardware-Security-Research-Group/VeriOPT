module TopModule(
    input in,  // Step 1a: Define the input port 'in' as a 1-bit input
    output out  // Step 1b: Define the output port 'out' as a 1-bit output
);

// Step 2a: Use a simple assignment statement to assign the value of 'in' to 'out'
// Since this is a combinational logic, we can directly assign 'in' to 'out'
assign out = in;  // This is the implementation of the combinational logic

endmodule
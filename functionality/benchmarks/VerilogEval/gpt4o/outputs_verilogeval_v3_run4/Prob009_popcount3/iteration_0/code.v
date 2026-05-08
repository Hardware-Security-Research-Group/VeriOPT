module TopModule (
    input  [2:0] in,   // Step 1: Define the input port 'in' as a 3-bit vector
    output [1:0] out   // Step 1: Define the output port 'out' as a 2-bit vector
);

// Step 2: Combinational Logic to Count the Number of '1's
// The expression (in[0] + in[1] + in[2]) calculates the population count
assign out = in[0] + in[1] + in[2]; 

// Step 3: Assign the Result to the Output
// The result of the above expression is directly assigned to 'out'

endmodule
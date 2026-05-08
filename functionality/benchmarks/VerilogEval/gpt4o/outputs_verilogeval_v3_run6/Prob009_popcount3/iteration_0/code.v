module TopModule (
    input [2:0] in,     // Step 2: Define a 3-bit input port named 'in'
    output [1:0] out    // Step 2: Define a 2-bit output port named 'out' to represent the count of '1's
);

// Step 3: Combinational Logic for Counting '1's
// Using a simple logic operation to count the number of 1's in the 3-bit input 'in'
assign out = in[0] + in[1] + in[2];

// Step 4: Assign Output
// The result of the population count is assigned to the output 'out'
// No additional logic is necessary here as the assignment above handles the output

endmodule
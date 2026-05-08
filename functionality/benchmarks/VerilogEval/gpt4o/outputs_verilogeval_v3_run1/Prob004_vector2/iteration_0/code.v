module TopModule (
    input  [31:0] in,   // Step 2: Declare the 32-bit input port
    output [31:0] out   // Step 2: Declare the 32-bit output port
);

// Step 3: Implement the byte reversal logic
// Step 4: Use an assign statement to map the input bits to the output in the reversed byte order
assign out = {in[7:0], in[15:8], in[23:16], in[31:24]};

endmodule // Step 5: End module
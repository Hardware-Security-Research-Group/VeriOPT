module TopModule(
    output out // Step 2: Output Declaration - Declare a single-bit output port named 'out'
);

// Step 3: Continuous Assignment - Use 'assign' statement to drive 'out' to logic low (0)
assign out = 1'b0;

endmodule
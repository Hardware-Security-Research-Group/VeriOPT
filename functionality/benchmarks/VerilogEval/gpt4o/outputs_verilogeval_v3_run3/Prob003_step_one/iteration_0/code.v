// Step 1: Module Declaration
module TopModule (
    output one  // Declare the output port 'one' as a one-bit output
);

// Step 2: Output Assignment
assign one = 1'b1;  // Continuously drive the output 'one' to logic high (1)

// Step 3: End of Module
endmodule
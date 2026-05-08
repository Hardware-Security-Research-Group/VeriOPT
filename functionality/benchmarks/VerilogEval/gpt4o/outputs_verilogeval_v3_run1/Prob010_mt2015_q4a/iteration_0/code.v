module TopModule (
    input x,   // Step 1: Declare the module and define input port x
    input y,   // Step 1: Define input port y
    output z   // Step 1: Define output port z
);

// Step 2: Declare an intermediate wire for the XOR result
wire xor_result;

// Step 3: Compute XOR of x and y
assign xor_result = x ^ y;

// Step 4: Compute AND of XOR result with x and assign to output z
assign z = xor_result & x;

// Step 5: End of module (implicitly done with the endmodule keyword)

endmodule
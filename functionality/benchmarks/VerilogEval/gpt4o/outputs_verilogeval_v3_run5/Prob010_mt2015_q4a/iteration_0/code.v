module TopModule (
    input x,        // Input x
    input y,        // Input y
    output z        // Output z
);

// Step 2: Declare Internal Wires
wire xor_result;   // Wire to store the result of x ^ y

// Step 3: Implement the Logic Function
// Perform XOR operation between x and y
assign xor_result = x ^ y;

// Perform AND operation between xor_result and x to get the final output z
assign z = xor_result & x;

endmodule
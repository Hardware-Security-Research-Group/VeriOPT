module TopModule (
    input [1:0] A,  // Step 1: Declare the 2-bit input port A
    input [1:0] B,  // Step 1: Declare the 2-bit input port B
    output z        // Step 1: Declare the 1-bit output port z
);

// Step 2: Implement the comparison logic using an assign statement
assign z = (A == B) ? 1'b1 : 1'b0;  // If A equals B, set z to 1, otherwise set z to 0

endmodule
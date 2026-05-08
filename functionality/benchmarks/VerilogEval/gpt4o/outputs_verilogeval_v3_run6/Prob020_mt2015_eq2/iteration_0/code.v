module TopModule (
    input [1:0] A,  // Step 2: Define the input port A as 2-bit wide
    input [1:0] B,  // Step 2: Define the input port B as 2-bit wide
    output z        // Step 2: Define the output port z as a 1-bit output
);

// Step 3: Implement combinational logic for equality check using assign statement
assign z = (A == B) ? 1'b1 : 1'b0;  // If A equals B, z is 1; otherwise, z is 0

endmodule
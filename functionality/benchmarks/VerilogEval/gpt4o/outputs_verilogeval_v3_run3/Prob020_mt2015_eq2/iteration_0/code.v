module TopModule (
    input [1:0] A,    // Step 1: Define input port A with 2 bits
    input [1:0] B,    // Step 1: Define input port B with 2 bits
    output z          // Step 1: Define output port z
);

    // Step 2: Implement the logic for equality comparison
    // Step 3: Implement the combinational logic
    assign z = (A == B) ? 1'b1 : 1'b0; // Output 1 if A equals B, else 0

endmodule
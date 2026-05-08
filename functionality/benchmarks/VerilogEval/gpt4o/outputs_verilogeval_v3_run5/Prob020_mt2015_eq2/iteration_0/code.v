module TopModule(
    input [1:0] A, // Step 1: Declare input port A as a 2-bit vector
    input [1:0] B, // Step 1: Declare input port B as a 2-bit vector
    output reg z   // Step 1: Declare output port z as a 1-bit signal
);

// Step 2: Use combinational logic to compare the inputs A and B
always @(*) begin
    // Step 3: Assign the output z based on the result of the comparison
    if (A == B) begin
        z = 1'b1; // If A equals B, set z to 1
    end else begin
        z = 1'b0; // If A does not equal B, set z to 0
    end
end

endmodule
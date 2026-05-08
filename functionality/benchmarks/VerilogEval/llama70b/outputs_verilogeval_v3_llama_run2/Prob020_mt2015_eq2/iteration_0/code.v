// Step 1: Declare the module name as TopModule with the specified input and output ports.
module TopModule(
    // Input ports: A (2 bits) and B (2 bits)
    input [1:0] A,
    input [1:0] B,
    // Output port: z (1 bit)
    output reg z
);

// Step 2: Implement the comparison logic to check if A is equal to B.
// This can be done using a simple equality check between the two 2-bit inputs A and B.
// The output of this comparison should be assigned to the output port z.
always @(*) begin
    // Step 3: Determine the specific implementation details for the comparison logic.
    // This can be done using a combination of logical operators (e.g., ==) to compare the two input values.
    // The result of the comparison should be a single bit (0 or 1) that indicates whether A is equal to B.
    z = (A == B)? 1'b1 : 1'b0;
end

// Step 4: Combine the implementation steps into a single Verilog module.
// The module should include the input and output port declarations, as well as the comparison logic.
// The output port z should be assigned the result of the comparison.
endmodule
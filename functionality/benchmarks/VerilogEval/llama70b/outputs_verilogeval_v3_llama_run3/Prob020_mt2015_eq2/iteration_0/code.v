module TopModule(
    input [1:0] A,
    input [1:0] B,
    output z
);

// Step 1: Declare the module TopModule with the specified interface
// The module name is declared as TopModule
// The input ports A (2 bits) and B (2 bits) are declared
// The output port z (1 bit) is declared

// Step 2: Compare the input values A and B
// Use a comparator to compare the values of A and B
// The comparator should produce an output of 1 if A = B, and 0 otherwise
wire compare_result;

// Step 3: Assign the output of the comparator to the output port z
// Use an assignment statement to assign the output of the comparator to the output port z
assign z = compare_result;

// Step 4: Implement the comparator logic
// Use a logical equality operator (e.g. ==) to compare the values of A and B
// Use a conditional statement (e.g. if-else) to produce the output of the comparator
always @(*) begin
    // Compare the values of A and B
    if (A == B) begin
        // If A = B, set compare_result to 1
        compare_result = 1'b1;
    end else begin
        // If A != B, set compare_result to 0
        compare_result = 1'b0;
    end
end

endmodule
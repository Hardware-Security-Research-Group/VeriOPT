module TopModule(
    input [2:0] a,
    input [2:0] b,
    output [2:0] out_or_bitwise,
    output out_or_logical,
    output [5:0] out_not
);

// Step 1: Define the module interface (already done in the module declaration)

// Step 2: Compute the bitwise-OR of the two vectors
// Use the bitwise-OR operator (|) to compute the bitwise-OR of a and b
assign out_or_bitwise = a | b; // Assign the result to out_or_bitwise

// Step 3: Compute the logical-OR of the two vectors
// Use the logical-OR operator (||) to compute the logical-OR of a and b
// Since a and b are vectors, we need to use a loop to check if any bit is 1
reg out_or_logical_reg;
always @(*) begin
    out_or_logical_reg = 1'b0;
    for (int i = 0; i < 3; i++) begin
        if (a[i] || b[i]) begin
            out_or_logical_reg = 1'b1;
            break;
        end
    end
end
assign out_or_logical = out_or_logical_reg; // Assign the result to out_or_logical

// Step 4: Compute the inverse (NOT) of both vectors
// Use the bitwise-NOT operator (~) to compute the inverse of a and b
// Assign the inverse of b to the upper half of out_not (bits [5:3])
// Assign the inverse of a to the lower half of out_not (bits [2:0])
assign out_not = {~b, ~a}; // Assign the inverse of b and a to out_not

// Step 5: Implement the module (already done in the above steps)

endmodule
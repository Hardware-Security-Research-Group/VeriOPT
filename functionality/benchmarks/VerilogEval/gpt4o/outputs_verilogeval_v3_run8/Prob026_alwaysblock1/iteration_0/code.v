module TopModule(
    input a,         // Input a
    input b,         // Input b
    output out_assign,     // Output using assign statement
    output reg out_alwaysblock // Output using always block
);

// Step 2: Implement AND Gate using Assign Statement
// Assign the AND operation result of a and b to out_assign
assign out_assign = a & b;

// Step 3: Implement AND Gate using Combinational Always Block
// Always block sensitive to changes in a or b
always @(*) begin
    // Perform the AND operation and assign to out_alwaysblock
    out_alwaysblock = a & b;
end

endmodule
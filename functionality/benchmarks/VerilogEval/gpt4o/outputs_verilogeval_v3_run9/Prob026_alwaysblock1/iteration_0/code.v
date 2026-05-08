module TopModule (
    input  a,          // Input a
    input  b,          // Input b
    output out_assign, // Output for assign statement
    output reg out_alwaysblock // Output for always block
);

// Step 2: Implement AND Gate using `assign` Statement
// 2a. Use an `assign` statement to implement AND operation on inputs a and b
assign out_assign = a & b;

// Step 3: Implement AND Gate using `always` Block
// 3a. Declare an internal reg type variable to hold the output of the AND operation
// This is already done by declaring `out_alwaysblock` as a reg type

// 3b. Use a combinational `always` block
always @(*) begin
    // 3c. Perform the AND operation on inputs a and b
    out_alwaysblock = a & b;
end

// Step 4: Connect the Internal Reg Variable to Output
// 4a. Ensure the internal reg variable is connected to the output `out_alwaysblock`
// This is inherently done in the `always` block

endmodule
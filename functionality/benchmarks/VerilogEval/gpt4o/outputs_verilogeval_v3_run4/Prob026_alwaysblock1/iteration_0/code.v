module TopModule (
    input a,            // Input port 'a'
    input b,            // Input port 'b'
    output out_assign,  // Output port 'out_assign' for assign statement
    output reg out_alwaysblock // Output port 'out_alwaysblock' for always block
);

// Step 2: Implement the AND Operation Using an Assign Statement
// 2a. Perform the logical AND operation on inputs 'a' and 'b'
// 2b. Assign the result to the output 'out_assign'
assign out_assign = a & b;

// Step 3: Implement the AND Operation Using a Combinational Always Block
// 3a. Declare 'out_alwaysblock' as a reg type for assignment inside always block
// 3b. Create an always block sensitive to changes in inputs 'a' or 'b'
always @(*) begin
    // 3c. Perform the logical AND operation on inputs 'a' and 'b'
    // 3d. Assign the result to the output 'out_alwaysblock'
    out_alwaysblock = a & b;
end

endmodule
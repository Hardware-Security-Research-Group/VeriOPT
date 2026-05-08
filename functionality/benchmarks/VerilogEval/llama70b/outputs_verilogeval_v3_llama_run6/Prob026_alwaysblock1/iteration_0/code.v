// Step 1: Declare the module
module TopModule(
    // Step 1.1: Declare the module name as TopModule
    input a, 
    input b, 
    output out_assign, 
    output out_alwaysblock
);

// Step 2: Implement the AND gate using an assign statement
// Step 2.1: Use the assign statement to implement a continuous assignment of the AND operation
// Step 2.2: Assign the result of the AND operation to the output port out_assign
assign out_assign = a & b; // Implementing AND gate using assign statement

// Step 3: Implement the AND gate using a combinational always block
// Step 3.1: Create a combinational always block that is sensitive to changes in inputs a and b
always @(*) begin // Combinational always block
    // Step 3.2: Inside the always block, implement the AND operation between inputs a and b
    // Step 3.3: Assign the result of the AND operation to the output port out_alwaysblock
    out_alwaysblock = a & b; // Implementing AND gate using combinational always block
end

endmodule
module TopModule(
    input a,
    input b,
    output out_assign,
    output reg out_alwaysblock
);

// Step 1: Declare the Module
// The module has been declared with the name 'TopModule' and the required input/output ports.

// Step 2: AND Gate Using `assign` Statement
// Implementing the AND operation using an assign statement
assign out_assign = a & b;

// Step 3: AND Gate Using Combinational `always` Block
// Declare a register for storing the result of the AND operation
// in the always block, which will be assigned to out_alwaysblock
always @(*) begin
    // Perform the AND operation within the always block
    out_alwaysblock = a & b;
end

endmodule
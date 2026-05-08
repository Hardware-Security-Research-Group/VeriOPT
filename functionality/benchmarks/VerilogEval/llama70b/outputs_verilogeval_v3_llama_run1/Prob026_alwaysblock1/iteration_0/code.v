module TopModule(
    input  a, 
    input  b, 
    output out_assign, 
    output reg out_alwaysblock
);

// step1: Implement AND gate using assign statement
// The assign statement should perform a logical AND operation on the inputs a and b
assign out_assign = a & b;

// step2: Implement AND gate using combinational always block
// The always block should be sensitive to changes in the inputs a and b
always @(*)
    // Inside the always block, perform a logical AND operation on the inputs a and b 
    // and assign the result to out_alwaysblock
    out_alwaysblock = a & b;

endmodule
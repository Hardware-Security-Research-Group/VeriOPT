module TopModule (
    input a,
    input b,
    input c,
    output out
);

// Step 1: Declare the module with specified inputs and output

// Step 2: Implement the logic derived from the Boolean expression
// The expression is: out = (a & ~b & ~c) | (b & ~c) | (~b & c) | (b & c)

assign out = (a & ~b & ~c) |   // a is 1, b and c are 0
             (b & ~c) |        // b is 1, c is 0
             (~b & c) |        // b is 0, c is 1
             (b & c);          // b and c are 1

// Step 3: Assign the output using the derived logic expression

// Step 4: Close the module definition

endmodule
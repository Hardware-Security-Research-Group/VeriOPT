module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

// Implementation based on the simplified Karnaugh map

// Step 1: Analyze the Karnaugh map and identify minterms
// Step 2: Simplify the boolean expression using the "don't care" conditions
// Step 3: Formulate the boolean expression for the output

// The simplified boolean expression derived from the Karnaugh map:
// out = (c & ~a & ~b) | (a & c) | (b & c)

// Step 4: Implement the Verilog module

assign out = (c & ~a & ~b) | (a & c) | (b & c);

// Step 5: Verification (to be done separately with a testbench)

endmodule
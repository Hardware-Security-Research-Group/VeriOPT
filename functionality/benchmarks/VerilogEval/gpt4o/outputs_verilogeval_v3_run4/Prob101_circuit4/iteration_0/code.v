module TopModule (
    input a,
    input b,
    input c,
    input d,
    output q
);

// Step 3: Implement the Combinational Logic in Verilog
// Logic Expression: q = c | (b & ~a)

// Step 4: Code the Implementation
assign q = c | (b & ~a); // Implement the logic expression derived from the truth table

endmodule
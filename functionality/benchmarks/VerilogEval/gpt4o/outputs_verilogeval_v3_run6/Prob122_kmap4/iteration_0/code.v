module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

// Step 3: Derive the Simplified Boolean Expression
// Based on the Karnaugh map, the simplified expression is derived as:
// out = (~a & ~b & d) | (~a & b & ~d) | (a & ~b & d) | (a & b & ~d)

// Step 4: Write the Verilog Code
assign out = (~a & ~b & d) | (~a & b & ~d) | (a & ~b & d) | (a & b & ~d);

endmodule
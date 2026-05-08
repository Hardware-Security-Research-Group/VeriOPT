module TopModule (
    input a,
    input b,
    input c,
    input d,
    output q
);

// Step 4: Implement the combinational logic for 'q'
// The output 'q' is determined by the derived expression: q = c | (b & ~c)
// This is based on analyzing the provided waveform table, where 'q' is 1 when:
// - 'c' is 1, regardless of other inputs
// - 'b' is 1 and 'c' is 0
assign q = c | (b & ~c);

endmodule
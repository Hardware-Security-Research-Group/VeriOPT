module TopModule (
    input a,  // Input port a
    input b,  // Input port b
    input c,  // Input port c
    input d,  // Input port d
    output q  // Output port q
);

// Fix: Refined combinational logic to capture all required conditions
// q = (b & d) | (c & (a | b))
assign q = (b & d) | (c & (a | b)); // Assign the refined logic expression to output q

endmodule
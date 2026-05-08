// Step 1: Analyze the simulation waveforms and determine the combinational logic
// Based on the simulation waveforms, the output 'q' is 1 when:
// - a is 0 and (d is 0 and c is 0) or (b is 1 and d is 1)
// - a is 1 and ((b is 1 and c is 0) or (d is 1 and c is 0))

// Step 2-5: Implement the combinational logic in the TopModule
module TopModule(
    input  a,
    input  b,
    input  c,
    input  d,
    output q
);

// Step 3: Identify the input conditions for output 'q'
// Output 'q' is 1 when the following conditions are met:
// - a is 0 and (d is 0 and c is 0) or (b is 1 and d is 1)
// - a is 1 and ((b is 1 and c is 0) or (d is 1 and c is 0))
assign q = (~a & ((~d & ~c) | (b & d))) | (a & ((b & ~c) | (d & ~c)));

// No need for additional logic or modules, the combinational logic is implemented above

endmodule
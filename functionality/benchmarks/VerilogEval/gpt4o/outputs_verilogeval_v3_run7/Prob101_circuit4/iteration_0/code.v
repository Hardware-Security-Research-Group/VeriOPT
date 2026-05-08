// Implementation of TopModule based on the provided waveforms

module TopModule(
    input a,    // Input a
    input b,    // Input b
    input c,    // Input c
    input d,    // Input d
    output q    // Output q
);

// Step 2: Logic Implementation
// Implement the logic expression derived from the waveform analysis:
// q = c OR (b AND NOT c)
assign q = c | (b & ~c);

endmodule
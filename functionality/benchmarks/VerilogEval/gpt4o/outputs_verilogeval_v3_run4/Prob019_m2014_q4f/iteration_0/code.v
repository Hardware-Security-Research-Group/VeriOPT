module TopModule (
    input in1,    // Input port in1
    input in2,    // Input port in2
    output out    // Output port out
);

// Step 3: Implement the AND Gate with a Bubble on `in2`

// Invert the input `in2` to create the bubble effect
wire in2_inverted;
assign in2_inverted = ~in2;

// Perform the AND operation between `in1` and the inverted `in2`
assign out = in1 & in2_inverted;

endmodule
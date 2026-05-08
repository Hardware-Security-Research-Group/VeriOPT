module TopModule (
    input [2:0] in,  // 3-bit input vector
    output [1:0] out // 2-bit output vector to represent population count
);

// Implementation Steps

// Step 1: Declare intermediate wires for each bit's contribution to the count
wire bit0, bit1, bit2;

// Step 2: Assign each bit of the input to a wire
assign bit0 = in[0];
assign bit1 = in[1];
assign bit2 = in[2];

// Step 3: Calculate the population count
// Use arithmetic addition to sum the individual bits
assign out = bit0 + bit1 + bit2;

endmodule
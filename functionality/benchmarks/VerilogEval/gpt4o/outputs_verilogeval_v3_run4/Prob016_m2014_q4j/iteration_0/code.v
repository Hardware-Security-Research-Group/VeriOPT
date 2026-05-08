// Step 1: Declare the TopModule with input and output ports
module TopModule (
    input  [3:0] x,   // 4-bit input
    input  [3:0] y,   // 4-bit input
    output [4:0] sum  // 5-bit output to include overflow
);

// Step 2: Initialize Wires for Carry Bits
wire [4:0] c;  // Carry bits, including carry out for overflow

// Initial carry-in is zero
assign c[0] = 0;

// Step 3: Implement Full Adders for Each Bit
genvar i;
generate
    for (i = 0; i < 4; i = i + 1) begin : full_adder_block
        // Each full adder computes sum and carry out
        assign sum[i] = x[i] ^ y[i] ^ c[i]; // Sum bit
        assign c[i+1] = (x[i] & y[i]) | (x[i] & c[i]) | (y[i] & c[i]); // Carry out
    end
endgenerate

// Step 4: Handle the Overflow Bit
// The final carry-out becomes the overflow bit
assign sum[4] = c[4];

// Step 5: Assign Output
// The output sum is already connected via the assignments in the generate block

endmodule
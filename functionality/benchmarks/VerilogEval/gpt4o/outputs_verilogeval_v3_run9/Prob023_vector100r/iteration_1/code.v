module TopModule (
    input [99:0] in,  // 100-bit input vector
    output [99:0] out // 100-bit output vector
);

// Logic to reverse the bit order of the input vector
genvar i;
generate
    // Iterate over each bit position
    for (i = 0; i < 100; i = i + 1) begin : bit_reverse
        // Assign the reversed bits to the output
        assign out[i] = in[99 - i];
    end
endgenerate

endmodule
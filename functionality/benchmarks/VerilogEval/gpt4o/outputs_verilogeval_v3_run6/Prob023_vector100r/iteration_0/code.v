module TopModule (
    input  [99:0] in,   // Step 1: 100-bit input declaration
    output [99:0] out   // Step 1: 100-bit output declaration
);

// Step 2: Logic to reverse the bits
generate
    genvar i;
    for (i = 0; i < 100; i = i + 1) begin
        // Reverse the bits: for input bit at position i, assign to output bit at position 99-i
        assign out[i] = in[99 - i];
    end
endgenerate

endmodule
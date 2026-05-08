module TopModule (
    input  wire [99:0] in,  // Step 2: Define input port 'in' as a 100-bit wire
    output wire [99:0] out  // Step 2: Define output port 'out' as a 100-bit wire
);

    // Step 3: Bit Reversal Logic
    // Use a generate block to reverse the bits from 'in' to 'out'
    genvar i;
    generate
        for (i = 0; i < 100; i = i + 1) begin : bit_reversal
            assign out[i] = in[99 - i]; // Assign each bit in reverse order
        end
    endgenerate

endmodule // Step 5: Close the module with 'endmodule'
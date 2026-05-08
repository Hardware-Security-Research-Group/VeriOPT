module TopModule (
    input  [7:0] in,   // Step 1: Declare the 8-bit input port
    output [7:0] out   // Step 1: Declare the 8-bit output port
);

    // Step 2 and 3: Reverse the bits of the input and assign to output.
    // The bit at position 0 of the input becomes the MSB of the output, and so on.
    assign out = {in[0], in[1], in[2], in[3], in[4], in[5], in[6], in[7]};

endmodule
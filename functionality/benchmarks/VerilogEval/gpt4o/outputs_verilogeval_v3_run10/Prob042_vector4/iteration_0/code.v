module TopModule(
    input  [7:0] in,   // Step 1: Define the 8-bit input port
    output [31:0] out  // Step 1: Define the 32-bit output port
);

    // Step 2: Extract the sign bit from the input
    wire sign_bit;
    assign sign_bit = in[7];

    // Step 3 & 4: Replicate the sign bit 24 times and concatenate with the original input
    assign out = { {24{sign_bit}}, in };

    // Step 5: The assignment above completes the output assignment

endmodule
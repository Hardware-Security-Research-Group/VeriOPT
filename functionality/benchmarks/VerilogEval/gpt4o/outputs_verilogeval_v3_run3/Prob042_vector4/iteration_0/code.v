module TopModule(
    input [7:0] in,   // Step 1: Module Declaration with 8-bit input port 'in'
    output [31:0] out // Step 1: Module Declaration with 32-bit output port 'out'
);

    // Step 2: Sign Bit Extraction
    wire sign_bit = in[7]; // Extract the most significant bit (MSB) for sign extension

    // Step 3: Replication and Concatenation
    // Replicate the sign bit 24 times and concatenate with the original 8-bit input
    assign out = { {24{sign_bit}}, in };

    // Step 4: Output Assignment
    // The concatenated result is directly assigned to the output 'out'

endmodule
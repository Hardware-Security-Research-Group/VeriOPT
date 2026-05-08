module TopModule(
    input [7:0] in,          // Step 1: Declare the module 'TopModule' with an 8-bit input port 'in'
    output [31:0] out        // and a 32-bit output port 'out'
);

    // Step 2: Sign-Extend the Input to 32 Bits
    // Extract the most significant bit (MSB) from the 8-bit input
    wire sign_bit = in[7];
    
    // Use the replication operator to replicate the sign bit (MSB) 24 times
    // Concatenate these 24 replicated bits with the original 8-bit input
    assign out = { {24{sign_bit}}, in };  // Step 3: Assign the concatenated result to the output

endmodule
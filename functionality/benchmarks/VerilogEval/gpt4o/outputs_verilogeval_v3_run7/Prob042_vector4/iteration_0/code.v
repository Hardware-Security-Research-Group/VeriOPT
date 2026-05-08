module TopModule (
    input [7:0] in,     // 8-bit input
    output [31:0] out   // 32-bit output
);

    // Step 2: Extract the most significant bit (MSB) of the input 'in'
    // This bit is the sign bit that will be replicated
    wire sign_bit = in[7];
    
    // Step 4: Concatenate the replicated sign bits with the original input
    // Step 3: Use the replication operator to create 24 copies of the sign bit
    // Assign the result to the output 'out'
    assign out = { {24{sign_bit}}, in };

endmodule
module TopModule (
    input [7:0] in,     // Step 1: Declare an 8-bit input port 'in'
    output parity       // Step 1: Declare a 1-bit output port 'parity'
);

    // Step 3: Parity Calculation Logic:
    // Calculate the even parity using XOR operation across all 8 bits of 'in'
    assign parity = in[0] ^ in[1] ^ in[2] ^ in[3] ^ in[4] ^ in[5] ^ in[6] ^ in[7];

    // Step 5: End Module
endmodule
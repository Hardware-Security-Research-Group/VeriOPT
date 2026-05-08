module TopModule(
    input [7:0] in,    // Step 2: Declare 8-bit input port 'in'
    output parity      // Step 2: Declare 1-bit output port 'parity'
);

// Step 3: Parity Calculation Logic
// Calculate even parity by XORing all bits of the input 'in'
assign parity = in[0] ^ in[1] ^ in[2] ^ in[3] ^ 
                in[4] ^ in[5] ^ in[6] ^ in[7];

endmodule
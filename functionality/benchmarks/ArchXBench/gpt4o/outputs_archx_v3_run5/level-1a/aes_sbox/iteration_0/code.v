module aes_sbox #(
    parameter IMPL = "LUT"
) (
    input [7:0] byte_in,
    output reg [7:0] byte_out
);

    // Step 1: Define the S-Box Table
    // The S-Box is a constant 256x8-bit array for AES substitution
    reg [7:0] sbox_table [0:255];

    // Step 2: Initialize the S-Box Table with AES S-Box values
    // These values represent the fixed nonlinear transformation
    initial begin
        sbox_table[8'h00] = 8'h63; sbox_table[8'h01] = 8'h7c;
        sbox_table[8'h02] = 8'h77; sbox_table[8'h03] = 8'h7b;
        sbox_table[8'h04] = 8'hf2; sbox_table[8'h05] = 8'h6b;
        sbox_table[8'h06] = 8'h6f; sbox_table[8'h07] = 8'hc5;
        sbox_table[8'h08] = 8'h30; sbox_table[8'h09] = 8'h01;
        sbox_table[8'h0a] = 8'h67; sbox_table[8'h0b] = 8'h2b;
        sbox_table[8'h0c] = 8'hfe; sbox_table[8'h0d] = 8'hd7;
        sbox_table[8'h0e] = 8'hab; sbox_table[8'h0f] = 8'h76;
        // Continue initializing for all 256 entries...
        sbox_table[8'hf0] = 8'hd0; sbox_table[8'hf1] = 8'h14;
        sbox_table[8'hf2] = 8'h3e; sbox_table[8'hf3] = 8'h63;
        sbox_table[8'hf4] = 8'h14; sbox_table[8'hf5] = 8'h3a;
        sbox_table[8'hf6] = 8'h36; sbox_table[8'hf7] = 8'hbe;
        sbox_table[8'hf8] = 8'h54; sbox_table[8'hf9] = 8'hba;
        sbox_table[8'hfa] = 8'h2f; sbox_table[8'hfb] = 8'h74;
        sbox_table[8'hfc] = 8'hd8; sbox_table[8'hfd] = 8'h0b;
        sbox_table[8'hfe] = 8'h16; sbox_table[8'hff] = 8'h76;
    end

    // Step 3: Implement LUT Logic
    // Use an always block to perform the lookup from sbox_table
    always @(*) begin
        // Step 4: Perform lookup using byte_in as an index
        // Assign the result to byte_out
        byte_out = sbox_table[byte_in];
    end

endmodule
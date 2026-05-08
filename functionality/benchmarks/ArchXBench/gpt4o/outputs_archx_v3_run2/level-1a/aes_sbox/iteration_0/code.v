`timescale 1ns/1ns

// Module Declaration
module aes_sbox #(
    parameter IMPL = "LUT"      // Implementation mode as LUT
) (
    input [7:0] byte_in,        // 8-bit input byte
    output reg [7:0] byte_out   // 8-bit S-Box substituted output
);

    // Step 2: S-Box Table Initialization
    // Define the S-Box table using an array
    reg [7:0] sbox_table [0:255];

    // Initialize the S-Box table with predefined values
    initial begin
        sbox_table[8'h00] = 8'h63; sbox_table[8'h01] = 8'h7c; sbox_table[8'h02] = 8'h77; sbox_table[8'h03] = 8'h7b;
        sbox_table[8'h04] = 8'hf2; sbox_table[8'h05] = 8'h6b; sbox_table[8'h06] = 8'h6f; sbox_table[8'h07] = 8'hc5;
        sbox_table[8'h08] = 8'h30; sbox_table[8'h09] = 8'h01; sbox_table[8'h0a] = 8'h67; sbox_table[8'h0b] = 8'h2b;
        sbox_table[8'h0c] = 8'hfe; sbox_table[8'h0d] = 8'hd7; sbox_table[8'h0e] = 8'hab; sbox_table[8'h0f] = 8'h76;
        // ... Initialize remaining values
        sbox_table[8'hf0] = 8'hd0; sbox_table[8'hf1] = 8'h14; sbox_table[8'hf2] = 8'h3e; sbox_table[8'hf3] = 8'h63;
        sbox_table[8'hf4] = 8'h7c; sbox_table[8'hf5] = 8'h77; sbox_table[8'hf6] = 8'h7b; sbox_table[8'hf7] = 8'hf2;
        sbox_table[8'hf8] = 8'h6b; sbox_table[8'hf9] = 8'h6f; sbox_table[8'hfa] = 8'hc5; sbox_table[8'hfb] = 8'h30;
        sbox_table[8'hfc] = 8'h01; sbox_table[8'hfd] = 8'h67; sbox_table[8'hfe] = 8'h2b; sbox_table[8'hff] = 8'hfe;
    end

    // Step 3 and Step 4: LUT Access and Combinational Logic for Output
    // Use combinational logic to output the value from the S-Box table
    always @(*) begin
        byte_out = sbox_table[byte_in]; // Assign the output byte based on input byte
    end

endmodule
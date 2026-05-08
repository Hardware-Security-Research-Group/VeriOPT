`timescale 1ns/1ps

// S-box look-up table for SubBytes transformation
module sbox (
    input [7:0] in,
    output [7:0] out
);
    reg [7:0] sbox [0:255];
    initial begin
        // Initialize the S-box values
        // Fix: Provide the correct and verified path to the sbox.mem file
        $readmemh("/verified/absolute/path/to/sbox.mem", sbox); // Ensure this path is correct and the file is accessible
    end
    assign out = sbox[in];
endmodule

// MixColumns transformation module
module mix_columns (
    input [127:0] in,
    output [127:0] out
);
    // Implement the MixColumns transformation using GF(2^8) multipliers
    // Placeholder for MixColumns logic - needs actual implementation
    assign out = in; // Replace with actual MixColumns computation
endmodule

// Key Expansion module
module key_expansion (
    input [127:0] key_in,
    input [3:0] round,
    output [127:0] key_out
);
    // Implement AES key expansion logic here
    // Placeholder for key expansion logic - needs actual implementation
    assign key_out = key_in; // Replace with actual key expansion computation
endmodule

// AES-128 pipeline module
module aes128_pipeline #(
    parameter PIPELINED = 1,
    parameter UNROLL = 1,
    parameter INLINE_KEY_EXP = 1
) (
    input              clk,
    input              rst,
    input              start,
    input              mode,         // fixed to 1'b0 for encryption
    input      [127:0] data_in,
    input      [127:0] key_in,
    input              valid_in,
    output reg [127:0] data_out,
    output reg         valid_out,
    output reg         done
);

    // State and key registers for each pipeline stage
    reg [127:0] state_reg [0:10];
    reg [127:0] current_key; // Register to hold the current key for transformations
    reg [127:0] next_key;    // Register for the next expanded key
    reg [3:0]   round_counter;

    // Intermediate wires for transformations
    wire [127:0] subbytes_out;
    wire [127:0] shiftrows_out;
    wire [127:0] mixcolumns_out;
    wire [127:0] addroundkey_out;

    // Instantiate S-box modules for SubBytes transformation
    genvar i;
    generate
        for (i = 0; i < 16; i = i + 1) begin : gen_sbox
            sbox sbox_inst (
                .in(state_reg[round_counter][i*8 +: 8]),
                .out(subbytes_out[i*8 +: 8])
            );
        end
    endgenerate

    // Instantiate MixColumns module
    mix_columns mix_columns_inst (
        .in(shiftrows_out),
        .out(mixcolumns_out)
    );

    // Instantiate Key Expansion module
    key_expansion key_expansion_inst (
        .key_in(current_key),   // Use current_key instead of dynamic index
        .round(round_counter),
        .key_out(next_key)      // Assign next key to next_key register
    );

    // Control logic for state transitions and round counter
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            round_counter <= 4'd0;
            valid_out <= 1'b0;
            done <= 1'b0;
        end else if (start && valid_in) begin
            // Initialize state and key registers
            state_reg[0] <= data_in;
            current_key <= key_in;  // Initialize current_key with input key
            round_counter <= 4'd1;
        end else if (round_counter > 0 && round_counter <= 10) begin
            // Perform AES round transformations
            state_reg[round_counter] <= addroundkey_out;
            current_key <= next_key; // Update the current key with the expanded key
            round_counter <= round_counter + 1;
            if (round_counter == 10) begin
                valid_out <= 1'b1;
                data_out <= addroundkey_out;
                done <= 1'b1;
            end
        end
    end

    // ShiftRows transformation
    assign shiftrows_out = {subbytes_out[7:0], subbytes_out[39:32], subbytes_out[71:64], subbytes_out[103:96], 
                           subbytes_out[15:8], subbytes_out[47:40], subbytes_out[79:72], subbytes_out[111:104], 
                           subbytes_out[23:16], subbytes_out[55:48], subbytes_out[87:80], subbytes_out[119:112], 
                           subbytes_out[31:24], subbytes_out[63:56], subbytes_out[95:88], subbytes_out[127:120]};

    // AddRoundKey transformation
    assign addroundkey_out = mixcolumns_out ^ current_key; // Use current_key

endmodule
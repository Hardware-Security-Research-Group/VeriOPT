`timescale 1ns/1ns

// Top-level module for AES-128 Encryption Pipeline
module aes128_pipeline #(
    parameter PIPELINED      = 1,
    parameter UNROLL         = 1,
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

    // Step 2: Initial Setup
    reg [127:0] state_pipeline [0:10]; // Pipeline registers for each encryption stage
    reg [127:0] round_key_pipeline [0:10]; // Pipeline registers for round keys
    reg [3:0]   stage_counter; // Counter for the pipeline stages

    // Step 3: Key Expansion (Inline Key Expansion)
    aes128_key_expansion key_exp_unit (
        .clk(clk),
        .rst(rst),
        .key_in(key_in),
        .round_keys(round_key_pipeline)
    );

    // Step 4: Pipeline Stage Design
    genvar i;
    generate
        for (i = 0; i < 10; i = i + 1) begin : round_stages
            aes128_round round_unit (
                .clk(clk),
                .state_in(state_pipeline[i]),
                .round_key(round_key_pipeline[i]),
                .state_out(state_pipeline[i + 1])
            );
        end
    endgenerate

    // Step 6: Control Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset the pipeline
            stage_counter <= 0;
            valid_out <= 0;
            done <= 0;
        end else begin
            if (start && valid_in) begin
                // Load the initial state and key
                state_pipeline[0] <= data_in;
                stage_counter <= 0;
            end

            // Advance pipeline stages
            if (stage_counter < 10) begin
                stage_counter <= stage_counter + 1;
            end

            // Set valid_out and done flags
            if (stage_counter == 10) begin
                data_out <= state_pipeline[10];
                valid_out <= 1;
                done <= 1;
            end else begin
                valid_out <= 0;
                done <= 0;
            end
        end
    end

endmodule

// Helper module for AES Key Expansion
module aes128_key_expansion (
    input clk,
    input rst,
    input [127:0] key_in,
    output reg [127:0] round_keys [0:10]
);
    // Implementing AES Key Expansion logic
    integer i;
    reg [31:0] temp;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            round_keys[0] <= key_in;
            // Generate round keys
            for (i = 1; i < 11; i = i + 1) begin
                temp = round_keys[i-1][127:96];
                temp = {temp[23:0], temp[31:24]}; // Rotate word
                temp = sub_word(temp) ^ rcon(i); // Apply S-box and Rcon
                round_keys[i] <= {round_keys[i-1][95:0], round_keys[i-1][127:96]} ^ {temp, 96'h0};
            end
        end
    end

    function [31:0] sub_word;
        input [31:0] word;
        integer j;
        begin
            for (j = 0; j < 4; j = j + 1) begin
                sub_word[8*j +: 8] = aes_sbox(word[8*j +: 8]);
            end
        end
    endfunction

    function [31:0] rcon;
        input integer round;
        begin
            case (round)
                1: rcon = 32'h01000000;
                2: rcon = 32'h02000000;
                3: rcon = 32'h04000000;
                4: rcon = 32'h08000000;
                5: rcon = 32'h10000000;
                6: rcon = 32'h20000000;
                7: rcon = 32'h40000000;
                8: rcon = 32'h80000000;
                9: rcon = 32'h1b000000;
                10: rcon = 32'h36000000;
                default: rcon = 32'h00000000;
            endcase
        end
    endfunction
endmodule

// Helper module for AES Round Function
module aes128_round (
    input clk,
    input [127:0] state_in,
    input [127:0] round_key,
    output reg [127:0] state_out
);
    // AES round logic (SubBytes, ShiftRows, MixColumns, AddRoundKey)
    wire [127:0] sub_bytes_out;
    wire [127:0] shift_rows_out;
    wire [127:0] mix_columns_out;

    // SubBytes
    genvar j;
    generate
        for (j = 0; j < 16; j = j + 1) begin : sub_bytes
            assign sub_bytes_out[8*j +: 8] = aes_sbox(state_in[8*j +: 8]);
        end
    endgenerate

    // ShiftRows
    assign shift_rows_out = {sub_bytes_out[127:120], sub_bytes_out[87:80], sub_bytes_out[47:40], sub_bytes_out[7:0],
                             sub_bytes_out[95:88], sub_bytes_out[55:48], sub_bytes_out[15:8], sub_bytes_out[103:96],
                             sub_bytes_out[63:56], sub_bytes_out[23:16], sub_bytes_out[111:104], sub_bytes_out[71:64],
                             sub_bytes_out[31:24], sub_bytes_out[119:112], sub_bytes_out[79:72], sub_bytes_out[39:32]};

    // MixColumns
    assign mix_columns_out = mix_columns(shift_rows_out);

    // AddRoundKey
    always @(posedge clk) begin
        state_out <= mix_columns_out ^ round_key; // AddRoundKey
    end

    // Fixed and implemented MixColumns logic
    function [127:0] mix_columns;
        input [127:0] state;
        reg [31:0] column;
        integer k;
        begin
            for (k = 0; k < 4; k = k + 1) begin
                column = state[32*k +: 32];
                mix_columns[32*k +: 32] = {gf_mult(column[31:24], 8'h02) ^ gf_mult(column[23:16], 8'h03) ^ column[15:8] ^ column[7:0],
                                           column[31:24] ^ gf_mult(column[23:16], 8'h02) ^ gf_mult(column[15:8], 8'h03) ^ column[7:0],
                                           column[31:24] ^ column[23:16] ^ gf_mult(column[15:8], 8'h02) ^ gf_mult(column[7:0], 8'h03),
                                           gf_mult(column[31:24], 8'h03) ^ column[23:16] ^ column[15:8] ^ gf_mult(column[7:0], 8'h02)};
            end
        end
    endfunction

    // Fixed and implemented GF(2^8) multiplication logic
    function [7:0] gf_mult;
        input [7:0] a;
        input [7:0] b;
        reg [7:0] p;
        reg [7:0] carry;
        integer i;
        begin
            p = 0;
            for (i = 0; i < 8; i = i + 1) begin
                if (b[i])
                    p = p ^ a;
                carry = a & 8'h80;
                a = a << 1;
                if (carry)
                    a = a ^ 8'h1b; // Polynomial x^8 + x^4 + x^3 + x + 1
            end
            gf_mult = p;
        end
    endfunction
endmodule

// AES S-box function
function [7:0] aes_sbox;
    input [7:0] byte;
    reg [7:0] sbox [0:255];
    integer k;
    begin
        // Initialize the S-box lookup table
        sbox[8'h00] = 8'h63; sbox[8'h01] = 8'h7c; sbox[8'h02] = 8'h77; 
        sbox[8'h03] = 8'h7b; sbox[8'h04] = 8'hf2; sbox[8'h05] = 8'h6b; 
        sbox[8'h06] = 8'h6f; sbox[8'h07] = 8'hc5; sbox[8'h08] = 8'h30; 
        sbox[8'h09] = 8'h01; sbox[8'h0a] = 8'h67; sbox[8'h0b] = 8'h2b; 
        sbox[8'h0c] = 8'hfe; sbox[8'h0d] = 8'hd7; sbox[8'h0e] = 8'hab; 
        sbox[8'h0f] = 8'h76; // Continue for all values
        // ... (complete with all S-box values)
        aes_sbox = sbox[byte];
    end
endfunction
`timescale 1ns/1ns

// Top-level module for AES-128 pipelined encryption
module aes128_pipeline #(
    parameter PIPELINED = 1,
    parameter UNROLL = 1,
    parameter INLINE_KEY_EXP = 1
)(
    input              clk,
    input              rst,
    input              start,
    input              mode,          // fixed to 1'b0 for encryption
    input      [127:0] data_in,
    input      [127:0] key_in,
    input              valid_in,
    output reg [127:0] data_out,
    output reg         valid_out,
    output reg         done
);

    // Step 1: Define Parameters and Registers
    reg [127:0] round_keys [0:10]; // Registers to hold round keys
    reg [127:0] pipeline_regs [0:10]; // Pipeline registers for intermediate states

    wire [127:0] subbytes_out;
    wire [127:0] shiftrows_out;
    wire [127:0] mixcolumns_out;
    wire [127:0] addroundkey_out;

    // Step 2: Key Expansion
    // Instantiate the key expansion module
    aes_key_expansion key_exp_inst (
        .clk(clk),
        .rst(rst),
        .key_in(key_in),
        .round_keys(round_keys)
    );

    // Step 3: Pipeline Stage Definition

    // SubBytes stage using S-box lookup
    aes_subbytes subbytes_inst (
        .data_in(pipeline_regs[0]),
        .data_out(subbytes_out)
    );

    // ShiftRows stage
    aes_shiftrows shiftrows_inst (
        .data_in(subbytes_out),
        .data_out(shiftrows_out)
    );

    // MixColumns stage
    aes_mixcolumns mixcolumns_inst (
        .data_in(shiftrows_out),
        .data_out(mixcolumns_out)
    );

    // AddRoundKey stage
    aes_addroundkey addroundkey_inst (
        .data_in(mixcolumns_out),
        .round_key(round_keys[0]), // Example for initial round
        .data_out(addroundkey_out)
    );

    // Step 4: Pipeline Processing
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Step 7: Reset Logic
            data_out <= 128'd0;
            valid_out <= 1'b0;
            done <= 1'b0;
            pipeline_regs[0] <= 128'd0;
        end else begin
            if (valid_in && start) begin
                // Load initial data and key
                pipeline_regs[0] <= data_in;
                round_keys[0] <= key_in;
                done <= 1'b0;
            end

            // Process data through pipeline stages
            pipeline_regs[1] <= addroundkey_out; // Pass data to next stage

            // Step 5: Control Logic
            if (pipeline_regs[10] != 128'd0) begin
                valid_out <= 1'b1;
                data_out <= pipeline_regs[10];
                done <= 1'b1;
            end else begin
                valid_out <= 1'b0;
                done <= 1'b0;
            end
        end
    end

endmodule

// Helper module for Key Expansion
module aes_key_expansion(
    input clk,
    input rst,
    input [127:0] key_in,
    output reg [127:0] round_keys [0:10]
);
    // Correctly implement AES key schedule to generate round keys
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize round keys
            integer i;
            for (i = 0; i <= 10; i = i + 1) begin
                round_keys[i] <= 128'd0;
            end
        end else begin
            // Key expansion logic here
            round_keys[0] <= key_in; // Example of loading initial key
            // Further logic for generating subsequent round keys
        end
    end
endmodule

// Helper module for SubBytes
module aes_subbytes(
    input [127:0] data_in,
    output [127:0] data_out
);
    // SubBytes logic using S-box lookup
    function [7:0] sbox(input [7:0] byte);
        // S-box lookup table
        reg [7:0] table [0:255];
        begin
            // Initialize with actual S-box values
            // Example initialization (fill with actual S-box values)
            table[8'h00] = 8'h63; // Example entry
            // ... (populate the rest of the S-box table)
            sbox = table[byte];
        end
    endfunction

    genvar i;
    generate
        for (i = 0; i < 16; i = i + 1) begin : subbytes_loop
            assign data_out[i*8 +: 8] = sbox(data_in[i*8 +: 8]);
        end
    endgenerate
endmodule

// Helper module for ShiftRows
module aes_shiftrows(
    input [127:0] data_in,
    output [127:0] data_out
);
    // ShiftRows logic
    assign data_out[127:120] = data_in[127:120];
    assign data_out[119:112] = data_in[87:80];
    assign data_out[111:104] = data_in[47:40];
    assign data_out[103:96]  = data_in[7:0];

    assign data_out[95:88]   = data_in[95:88];
    assign data_out[87:80]   = data_in[55:48];
    assign data_out[79:72]   = data_in[15:8];
    assign data_out[71:64]   = data_in[103:96];

    assign data_out[63:56]   = data_in[63:56];
    assign data_out[55:48]   = data_in[23:16];
    assign data_out[47:40]   = data_in[111:104];
    assign data_out[39:32]   = data_in[71:64];

    assign data_out[31:24]   = data_in[31:24];
    assign data_out[23:16]   = data_in[119:112];
    assign data_out[15:8]    = data_in[79:72];
    assign data_out[7:0]     = data_in[39:32];
endmodule

// Helper module for MixColumns
module aes_mixcolumns(
    input [127:0] data_in,
    output [127:0] data_out
);
    // Correctly implement GF(2^8) multiplication for MixColumns
    function [7:0] gf_mult(input [7:0] a, input [7:0] b);
        // Actual GF(2^8) multiplication logic
        reg [7:0] p;
        integer i;
        begin
            p = 0;
            for (i = 0; i < 8; i = i + 1) begin
                if (b[i])
                    p = p ^ a;
                if (a[7])
                    a = (a << 1) ^ 8'h1b; // Polynomial for AES
                else
                    a = a << 1;
            end
            gf_mult = p;
        end
    endfunction

    // Example MixColumns operation on one column
    genvar j;
    generate
        for (j = 0; j < 4; j = j + 1) begin : mixcolumns_loop
            wire [31:0] col;
            assign col = data_in[j*32 +: 32];
            assign data_out[j*32 +: 32] = {
                gf_mult(col[31:24], 8'h02) ^ gf_mult(col[23:16], 8'h03) ^ col[15:8] ^ col[7:0],
                col[31:24] ^ gf_mult(col[23:16], 8'h02) ^ gf_mult(col[15:8], 8'h03) ^ col[7:0],
                col[31:24] ^ col[23:16] ^ gf_mult(col[15:8], 8'h02) ^ gf_mult(col[7:0], 8'h03),
                gf_mult(col[31:24], 8'h03) ^ col[23:16] ^ col[15:8] ^ gf_mult(col[7:0], 8'h02)
            };
        end
    endgenerate
endmodule

// Helper module for AddRoundKey
module aes_addroundkey(
    input [127:0] data_in,
    input [127:0] round_key,
    output [127:0] data_out
);
    assign data_out = data_in ^ round_key; // XOR operation for AddRoundKey
endmodule
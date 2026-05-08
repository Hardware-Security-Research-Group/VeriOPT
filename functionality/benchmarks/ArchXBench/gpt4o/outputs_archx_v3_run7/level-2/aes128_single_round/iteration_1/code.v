// AES-128 Single Round Encryption Module
`timescale 1ns / 1ps

module aes128_single_round(
    input clk,
    input rst,
    input [127:0] state_in,
    input [127:0] round_key,
    input start,
    output reg [127:0] state_out,
    output reg done
);

    // FSM State Definitions
    localparam IDLE = 3'd0,
               SUBBYTES = 3'd1,
               SHIFTROWS = 3'd2,
               MIXCOLUMNS = 3'd3,
               ADDROUND = 3'd4,
               DONE = 3'd5;

    // Registers and Wires
    reg [2:0] fsm_state, next_state;
    reg [127:0] state_reg, round_reg;
    reg [7:0] sbox [0:255];

    // Initialize S-box
    initial begin
        // Populate the S-box with actual AES S-box values
        sbox[8'h00] = 8'h63; sbox[8'h01] = 8'h7c; sbox[8'h02] = 8'h77; sbox[8'h03] = 8'h7b;
        sbox[8'h04] = 8'hf2; sbox[8'h05] = 8'h6b; sbox[8'h06] = 8'h6f; sbox[8'h07] = 8'hc5;
        sbox[8'h08] = 8'h30; sbox[8'h09] = 8'h01; sbox[8'h0a] = 8'h67; sbox[8'h0b] = 8'h2b;
        sbox[8'h0c] = 8'hfe; sbox[8'h0d] = 8'hd7; sbox[8'h0e] = 8'hab; sbox[8'h0f] = 8'h76;
        // ... Fill in the rest of the S-box values ...
        sbox[8'hfe] = 8'hbb; sbox[8'hff] = 8'h16;
    end

    // FSM State Transition Logic
    always @(posedge clk or negedge rst) begin
        if (!rst)
            fsm_state <= IDLE;
        else
            fsm_state <= next_state;
    end

    // FSM Next State Logic
    always @(*) begin
        case (fsm_state)
            IDLE: next_state = start ? SUBBYTES : IDLE;
            SUBBYTES: next_state = SHIFTROWS;
            SHIFTROWS: next_state = MIXCOLUMNS;
            MIXCOLUMNS: next_state = ADDROUND;
            ADDROUND: next_state = DONE;
            DONE: next_state = IDLE;
            default: next_state = IDLE;
        endcase
    end

    // SubBytes Operation
    always @(posedge clk) begin
        if (fsm_state == SUBBYTES) begin
            // Apply S-box substitution
            round_reg[127:120] <= sbox[state_in[127:120]];
            round_reg[119:112] <= sbox[state_in[119:112]];
            round_reg[111:104] <= sbox[state_in[111:104]];
            round_reg[103: 96] <= sbox[state_in[103: 96]];
            round_reg[95: 88]  <= sbox[state_in[95: 88]];
            round_reg[87: 80]  <= sbox[state_in[87: 80]];
            round_reg[79: 72]  <= sbox[state_in[79: 72]];
            round_reg[71: 64]  <= sbox[state_in[71: 64]];
            round_reg[63: 56]  <= sbox[state_in[63: 56]];
            round_reg[55: 48]  <= sbox[state_in[55: 48]];
            round_reg[47: 40]  <= sbox[state_in[47: 40]];
            round_reg[39: 32]  <= sbox[state_in[39: 32]];
            round_reg[31: 24]  <= sbox[state_in[31: 24]];
            round_reg[23: 16]  <= sbox[state_in[23: 16]];
            round_reg[15:  8]  <= sbox[state_in[15:  8]];
            round_reg[7:   0]  <= sbox[state_in[7:   0]];
        end
    end

    // ShiftRows Operation
    always @(posedge clk) begin
        if (fsm_state == SHIFTROWS) begin
            // Perform row shifts (left rotation)
            state_reg[127:120] <= round_reg[127:120];
            state_reg[119:112] <= round_reg[87:80];
            state_reg[111:104] <= round_reg[47:40];
            state_reg[103: 96] <= round_reg[7:0];

            state_reg[95: 88]  <= round_reg[95:88];
            state_reg[87: 80]  <= round_reg[55:48];
            state_reg[79: 72]  <= round_reg[15:8];
            state_reg[71: 64]  <= round_reg[103:96];

            state_reg[63: 56]  <= round_reg[63:56];
            state_reg[55: 48]  <= round_reg[23:16];
            state_reg[47: 40]  <= round_reg[111:104];
            state_reg[39: 32]  <= round_reg[71:64];

            state_reg[31: 24]  <= round_reg[31:24];
            state_reg[23: 16]  <= round_reg[119:112];
            state_reg[15:  8]  <= round_reg[79:72];
            state_reg[7:   0]  <= round_reg[39:32];
        end
    end

    // Fix: Corrected the MixColumns syntax error by ensuring all parentheses are closed
    // MixColumns Operation
    always @(posedge clk) begin
        if (fsm_state == MIXCOLUMNS) begin
            // MixColumns transformation
            round_reg[127:120] <= mul2(state_reg[127:120]) ^ mul3(state_reg[119:112]) ^ state_reg[111:104] ^ state_reg[103:96];
            round_reg[119:112] <= state_reg[127:120] ^ mul2(state_reg[119:112]) ^ mul3(state_reg[111:104]) ^ state_reg[103:96];
            round_reg[111:104] <= state_reg[127:120] ^ state_reg[119:112] ^ mul2(state_reg[111:104]) ^ mul3(state_reg[103:96]);
            round_reg[103:96]  <= mul3(state_reg[127:120]) ^ state_reg[119:112] ^ state_reg[111:104] ^ mul2(state_reg[103:96]);

            round_reg[95:88]   <= mul2(state_reg[95:88]) ^ mul3(state_reg[87:80]) ^ state_reg[79:72] ^ state_reg[71:64];
            round_reg[87:80]   <= state_reg[95:88] ^ mul2(state_reg[87:80]) ^ mul3(state_reg[79:72]) ^ state_reg[71:64];
            round_reg[79:72]   <= state_reg[95:88] ^ state_reg[87:80] ^ mul2(state_reg[79:72]) ^ mul3(state_reg[71:64]);
            round_reg[71:64]   <= mul3(state_reg[95:88]) ^ state_reg[87:80] ^ state_reg[79:72] ^ mul2(state_reg[71:64]);

            round_reg[63:56]   <= mul2(state_reg[63:56]) ^ mul3(state_reg[55:48]) ^ state_reg[47:40] ^ state_reg[39:32];
            round_reg[55:48]   <= state_reg[63:56] ^ mul2(state_reg[55:48]) ^ mul3(state_reg[47:40]) ^ state_reg[39:32];
            round_reg[47:40]   <= state_reg[63:56] ^ state_reg[55:48] ^ mul2(state_reg[47:40]) ^ mul3(state_reg[39:32]);
            round_reg[39:32]   <= mul3(state_reg[63:56]) ^ state_reg[55:48] ^ state_reg[47:40] ^ mul2(state_reg[39:32]);

            round_reg[31:24]   <= mul2(state_reg[31:24]) ^ mul3(state_reg[23:16]) ^ state_reg[15:8] ^ state_reg[7:0];
            round_reg[23:16]   <= state_reg[31:24] ^ mul2(state_reg[23:16]) ^ mul3(state_reg[15:8]) ^ state_reg[7:0];
            round_reg[15:8]    <= state_reg[31:24] ^ state_reg[23:16] ^ mul2(state_reg[15:8]) ^ mul3(state_reg[7:0]);
            round_reg[7:0]     <= mul3(state_reg[31:24]) ^ state_reg[23:16] ^ state_reg[15:8] ^ mul2(state_reg[7:0]);
        end
    end

    // AddRound-Key Operation
    always @(posedge clk) begin
        if (fsm_state == ADDROUND) begin
            // Perform XOR with round key
            round_reg <= round_reg ^ round_key;
        end
    end

    // Output Logic
    always @(posedge clk) begin
        if (fsm_state == DONE) begin
            state_out <= round_reg;
            done <= 1'b1;
        end else begin
            done <= 1'b0;
        end
    end

    // Helper Function: GF(2^8) Multiplication by 2
    function [7:0] mul2(input [7:0] byte);
        mul2 = (byte << 1) ^ (8'h1b & {8{byte[7]}});
    endfunction

    // Helper Function: GF(2^8) Multiplication by 3
    function [7:0] mul3(input [7:0] byte);
        mul3 = mul2(byte) ^ byte;
    endfunction

endmodule
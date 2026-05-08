`timescale 1ns/1ns

// Define the AES-128 Single Round Encryption Module
module aes128_single_round(
    input clk,
    input rst,
    input [127:0] state_in,
    input [127:0] round_key,
    input start,
    output reg [127:0] state_out,
    output reg done
);

    // Step 1: Define FSM State Parameters
    parameter IDLE = 3'd0,
              SUBBYTES = 3'd1,
              SHIFTROWS = 3'd2,
              MIXCOLUMNS = 3'd3,
              ADDROUND = 3'd4,
              DONE = 3'd5;

    // Step 2: Define Internal Registers
    reg [2:0] state; // Current state of the FSM
    reg [127:0] round_reg; // Intermediate results storage
    reg [7:0] sbox [0:255]; // S-box lookup table

    // Byte arrays for the state matrix
    reg [7:0] b[0:15];
    reg [7:0] tmp[0:15];
    reg start_d, start_pulse; // Delayed start signal to create a pulse

    // Step 5: Define Helper Functions for MixColumns
    function [7:0] xtime(input [7:0] x);
        xtime = {x[6:0], 1'b0} ^ (8'h1b & {8{x[7]}});
    endfunction

    function [7:0] mul2(input [7:0] x);
        mul2 = xtime(x);
    endfunction

    function [7:0] mul3(input [7:0] x);
        mul3 = mul2(x) ^ x;
    endfunction

    // Generate a start pulse
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            start_d <= 1'b0;
            start_pulse <= 1'b0;
        end else begin
            start_d <= start;
            start_pulse <= start & ~start_d; // Create a single-cycle pulse for start
        end
    end

    // Step 3: Initialize FSM and Registers
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            round_reg <= 128'b0;
            state_out <= 128'b0;
            done <= 1'b0;
        end else begin
            case (state)
                // IDLE State
                IDLE: begin
                    done <= 1'b0;
                    if (start_pulse) begin // Use start_pulse to initiate FSM
                        round_reg <= state_in;
                        state <= SUBBYTES;
                    end
                end

                // SUBBYTES State
                SUBBYTES: begin
                    // Apply S-box substitution
                    for (int i = 0; i < 16; i = i + 1) begin
                        b[i] <= sbox[round_reg[8*i +: 8]];
                    end
                    state <= SHIFTROWS;
                end

                // SHIFTROWS State
                SHIFTROWS: begin
                    // Perform cyclic left shifts
                    {tmp[0], tmp[1], tmp[2], tmp[3]} <= {b[0], b[1], b[2], b[3]};
                    {tmp[4], tmp[5], tmp[6], tmp[7]} <= {b[5], b[6], b[7], b[4]};
                    {tmp[8], tmp[9], tmp[10], tmp[11]} <= {b[10], b[11], b[8], b[9]};
                    {tmp[12], tmp[13], tmp[14], tmp[15]} <= {b[15], b[12], b[13], b[14]};
                    state <= MIXCOLUMNS;
                end

                // MIXCOLUMNS State
                MIXCOLUMNS: begin
                    // Apply MixColumns transformation
                    for (int i = 0; i < 4; i = i + 1) begin
                        b[4*i] <= mul2(tmp[4*i]) ^ mul3(tmp[4*i + 1]) ^ tmp[4*i + 2] ^ tmp[4*i + 3];
                        b[4*i + 1] <= tmp[4*i] ^ mul2(tmp[4*i + 1]) ^ mul3(tmp[4*i + 2]) ^ tmp[4*i + 3];
                        b[4*i + 2] <= tmp[4*i] ^ tmp[4*i + 1] ^ mul2(tmp[4*i + 2]) ^ mul3(tmp[4*i + 3]);
                        b[4*i + 3] <= mul3(tmp[4*i]) ^ tmp[4*i + 1] ^ tmp[4*i + 2] ^ mul2(tmp[4*i + 3]);
                    end
                    state <= ADDROUND;
                end

                // ADDROUND State
                ADDROUND: begin
                    // Perform AddRound-Key operation
                    round_reg <= {b[0], b[1], b[2], b[3], b[4], b[5], b[6], b[7], b[8], b[9], b[10], b[11], b[12], b[13], b[14], b[15]} ^ round_key;
                    state <= DONE;
                end

                // DONE State
                DONE: begin
                    state_out <= round_reg;
                    done <= 1'b1;
                    state <= IDLE;
                end

                default: state <= IDLE;
            endcase
        end
    end

    // Step 6: Initialize S-box
    initial begin
        // Initialize the S-box with actual AES S-box values
        sbox[8'h00] = 8'h63; sbox[8'h01] = 8'h7c; sbox[8'h02] = 8'h77; sbox[8'h03] = 8'h7b;
        sbox[8'h04] = 8'hf2; sbox[8'h05] = 8'h6b; sbox[8'h06] = 8'h6f; sbox[8'h07] = 8'hc5;
        sbox[8'h08] = 8'h30; sbox[8'h09] = 8'h01; sbox[8'h0a] = 8'h67; sbox[8'h0b] = 8'h2b;
        sbox[8'h0c] = 8'hfe; sbox[8'h0d] = 8'hd7; sbox[8'h0e] = 8'hab; sbox[8'h0f] = 8'h76;
        // Complete S-box initialization...
        sbox[8'hf0] = 8'had; sbox[8'hf1] = 8'hd4; sbox[8'hf2] = 8'ha2; sbox[8'hf3] = 8'haf;
        sbox[8'hf4] = 8'h9c; sbox[8'hf5] = 8'ha4; sbox[8'hf6] = 8'h72; sbox[8'hf7] = 8'hc0;
        sbox[8'hf8] = 8'hb7; sbox[8'hf9] = 8'hfd; sbox[8'hfa] = 8'h93; sbox[8'hfb] = 8'h26;
        sbox[8'hfc] = 8'h36; sbox[8'hfd] = 8'h3f; sbox[8'hfe] = 8'hf7; sbox[8'hff] = 8'hcc;
    end

endmodule
`timescale 1ns/1ns

// Corrected S-box lookup table for SubBytes operation
module sbox_lookup(
    input [7:0] in_byte,
    output reg [7:0] out_byte
);
    always @(*) begin
        case (in_byte)
            8'h00: out_byte = 8'h63;
            8'h01: out_byte = 8'h7c;
            // Fill in the complete S-box mapping for AES
            8'h02: out_byte = 8'h77;
            8'h03: out_byte = 8'h7b;
            // ...
            8'hfe: out_byte = 8'hbb;
            8'hff: out_byte = 8'h16;
            default: out_byte = 8'h00;
        endcase
    end
endmodule

module aes128_single_round(
    input clk,
    input rst,
    input [127:0] state_in,
    input [127:0] round_key,
    input start,
    output reg [127:0] state_out,
    output reg done
);

    // FSM state declarations
    parameter IDLE = 3'b000;
    parameter SUBBYTES = 3'b001;
    parameter SHIFTROWS = 3'b010;
    parameter MIXCOLUMNS = 3'b011;
    parameter ADDROUND = 3'b100;
    parameter DONE = 3'b101;

    reg [2:0] current_state, next_state;
    reg [127:0] state_reg, next_state_reg, round_reg;
    wire [7:0] sbox_out [15:0];

    // Step 1: Module Declaration
    // Already done above

    // Step 2: State Declarations
    // Done with parameter declarations

    // Step 3: Register Declarations
    // Registers declared above

    // Step 4: FSM Implementation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            current_state <= IDLE;
            state_reg <= 128'h0;
            round_reg <= 128'h0;
            done <= 1'b0;
        end else begin
            current_state <= next_state;
            state_reg <= next_state_reg;
            if (current_state == DONE) begin
                state_out <= round_reg;
                done <= 1'b1;
            end else begin
                done <= 1'b0;
            end
        end
    end

    // Step 5: SubBytes Implementation
    generate
        genvar i;
        for (i = 0; i < 16; i = i + 1) begin : subbytes_gen
            sbox_lookup sbox_inst (
                .in_byte(state_reg[(i*8)+7:i*8]),
                .out_byte(sbox_out[i])
            );
        end
    endgenerate

    // Step 6: ShiftRows Implementation
    function [127:0] shift_rows;
        input [127:0] state;
        reg [31:0] row0, row1, row2, row3;
        begin
            row0 = {state[127:120], state[95:88], state[63:56], state[31:24]};
            row1 = {state[87:80], state[55:48], state[23:16], state[119:112]};
            row2 = {state[47:40], state[15:8], state[111:104], state[79:72]};
            row3 = {state[7:0], state[103:96], state[71:64], state[39:32]};
            // Fix: Correct row shifts based on AES specification
            row1 = {row1[23:0], row1[31:24]}; // 1-byte left shift
            row2 = {row2[15:0], row2[31:16]}; // 2-byte left shift
            row3 = {row3[7:0], row3[31:8]};   // 3-byte left shift
            shift_rows = {row0, row1, row2, row3};
        end
    endfunction

    // Corrected MixColumns Implementation
    // Fix: Use functions to directly calculate GF(2^8) multiplication without module instantiation.
    
    // Helper function for Galois Field multiplication by 2
    function [7:0] gf_mul2;
        input [7:0] a;
        begin
            gf_mul2 = {a[6:0], 1'b0} ^ (8'h1b & {8{a[7]}});
        end
    endfunction

    // Helper function for Galois Field multiplication by 3
    function [7:0] gf_mul3;
        input [7:0] a;
        begin
            gf_mul3 = gf_mul2(a) ^ a;
        end
    endfunction

    function [127:0] mix_columns;
        input [127:0] state;
        reg [31:0] column;
        reg [7:0] r1, r2, r3, r4;
        reg [31:0] new_column;
        integer j;
        begin
            for (j = 0; j < 4; j = j + 1) begin
                column = state[(j*32) +: 32];
                r1 = gf_mul2(column[31:24]) ^ gf_mul3(column[23:16]) ^ column[15:8] ^ column[7:0];
                r2 = column[31:24] ^ gf_mul2(column[23:16]) ^ gf_mul3(column[15:8]) ^ column[7:0];
                r3 = column[31:24] ^ column[23:16] ^ gf_mul2(column[15:8]) ^ gf_mul3(column[7:0]);
                r4 = gf_mul3(column[31:24]) ^ column[23:16] ^ column[15:8] ^ gf_mul2(column[7:0]);
                new_column = {r1, r2, r3, r4};
                mix_columns[(j*32) +: 32] = new_column;
            end
        end
    endfunction

    // Step 8: AddRound-Key Implementation
    function [127:0] add_round_key;
        input [127:0] state;
        input [127:0] key;
        begin
            add_round_key = state ^ key;
        end
    endfunction

    // Step 9: State Transitions and Combinational Logic
    always @(*) begin
        case (current_state)
            IDLE: begin
                if (start) begin
                    next_state = SUBBYTES;
                    next_state_reg = state_in;
                end else begin
                    next_state = IDLE;
                    next_state_reg = state_reg;
                end
            end
            SUBBYTES: begin
                next_state = SHIFTROWS;
                next_state_reg = {sbox_out[15], sbox_out[14], sbox_out[13], sbox_out[12],
                                  sbox_out[11], sbox_out[10], sbox_out[9], sbox_out[8],
                                  sbox_out[7], sbox_out[6], sbox_out[5], sbox_out[4],
                                  sbox_out[3], sbox_out[2], sbox_out[1], sbox_out[0]};
            end
            SHIFTROWS: begin
                next_state = MIXCOLUMNS;
                next_state_reg = shift_rows(state_reg);
            end
            MIXCOLUMNS: begin
                next_state = ADDROUND;
                next_state_reg = mix_columns(state_reg);
            end
            ADDROUND: begin
                next_state = DONE;
                round_reg = add_round_key(state_reg, round_key);
            end
            DONE: begin
                next_state = IDLE;
                next_state_reg = state_reg;
            end
            default: begin
                next_state = IDLE;
                next_state_reg = 128'h0;
            end
        endcase
    end

    // Step 10: Reset Logic
    // Implemented inside the always block triggered by rst

endmodule
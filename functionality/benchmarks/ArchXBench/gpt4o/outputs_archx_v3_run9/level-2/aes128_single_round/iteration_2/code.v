`timescale 1ns/1ns

module aes128_single_round(
    input clk,
    input rst,
    input [127:0] state_in,
    input [127:0] round_key,
    input start,
    output reg [127:0] state_out,
    output reg done
);

// Step 1: Define Parameters for FSM States
parameter IDLE = 3'b000, SUBBYTES = 3'b001, SHIFTROWS = 3'b010, MIXCOLUMNS = 3'b011, ADDROUND = 3'b100, DONE = 3'b101;

// Step 2: Declare Registers
reg [2:0] state, next_state;
reg [127:0] round_reg;

// Step 3: FSM State Transitions
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // On reset, go to IDLE state
        state <= IDLE;
        done <= 0;
    end else begin
        state <= next_state;
    end
end

// Step 4: FSM Control Logic
always @(*) begin
    case(state)
        IDLE: begin
            if (start)
                next_state = SUBBYTES;
            else
                next_state = IDLE;
        end
        SUBBYTES: next_state = SHIFTROWS;
        SHIFTROWS: next_state = MIXCOLUMNS;
        MIXCOLUMNS: next_state = ADDROUND;
        ADDROUND: next_state = DONE;
        DONE: next_state = IDLE;
        default: next_state = IDLE;
    endcase
end

// Step 5: Implement SubBytes Operation using S-box
function [7:0] sub_byte; // Correct function header with return type
    input [7:0] byte; // Fix: Declare input with type
    reg [7:0] sbox [0:255]; // Local variable declaration
    begin
        // Complete S-box initialization
        sbox[8'h00] = 8'h63; sbox[8'h01] = 8'h7c; sbox[8'h02] = 8'h77; sbox[8'h03] = 8'h7b;
        sbox[8'h04] = 8'hf2; sbox[8'h05] = 8'h6b; sbox[8'h06] = 8'h6f; sbox[8'h07] = 8'hc5;
        sbox[8'h08] = 8'h30; sbox[8'h09] = 8'h01; sbox[8'h0a] = 8'h67; sbox[8'h0b] = 8'h2b;
        sbox[8'h0c] = 8'hfe; sbox[8'h0d] = 8'hd7; sbox[8'h0e] = 8'hab; sbox[8'h0f] = 8'h76;
        // ... (fill in the rest of the S-box)
        sbox[8'hf0] = 8'hd0; sbox[8'hf1] = 8'hef; sbox[8'hf2] = 8'haa; sbox[8'hf3] = 8'hfb;
        sbox[8'hf4] = 8'h43; sbox[8'hf5] = 8'h4d; sbox[8'hf6] = 8'h33; sbox[8'hf7] = 8'h85;
        sbox[8'hf8] = 8'h45; sbox[8'hf9] = 8'hf9; sbox[8'hfa] = 8'h02; sbox[8'hfb] = 8'h7f;
        sbox[8'hfc] = 8'h50; sbox[8'hfd] = 8'h3c; sbox[8'hfe] = 8'h9f; sbox[8'hff] = 8'ha8;

        sub_byte = sbox[byte]; // Output assignment
    end
endfunction

// Step 6: Implement ShiftRows Operation
function [127:0] shift_rows; // Correct function header with return type
    input [127:0] state; // Fix: Declare input with type
    reg [127:0] temp;
    begin
        // Perform cyclic left shifts
        temp[127:120] = state[127:120];
        temp[119:112] = state[87:80];
        temp[111:104] = state[47:40];
        temp[103:96] = state[7:0];
        
        temp[95:88] = state[95:88];
        temp[87:80] = state[55:48];
        temp[79:72] = state[15:8];
        temp[71:64] = state[103:96];
        
        temp[63:56] = state[63:56];
        temp[55:48] = state[23:16];
        temp[47:40] = state[111:104];
        temp[39:32] = state[79:72];

        temp[31:24] = state[31:24];
        temp[23:16] = state[119:112];
        temp[15:8] = state[87:80];
        temp[7:0] = state[55:48];

        shift_rows = temp;
    end
endfunction

// Step 7: Implement MixColumns Operation
function [31:0] mix_column; // Correct function header with return type
    input [31:0] column; // Fix: Declare input with type
    reg [7:0] a0, a1, a2, a3;
    reg [7:0] r0, r1, r2, r3;
    begin
        a0 = column[31:24];
        a1 = column[23:16];
        a2 = column[15:8];
        a3 = column[7:0];

        r0 = mul2(a0) ^ mul3(a1) ^ a2 ^ a3;
        r1 = a0 ^ mul2(a1) ^ mul3(a2) ^ a3;
        r2 = a0 ^ a1 ^ mul2(a2) ^ mul3(a3);
        r3 = mul3(a0) ^ a1 ^ a2 ^ mul2(a3);

        mix_column = {r0, r1, r2, r3};
    end
endfunction

// Helper Functions for MixColumns
function [7:0] xtime; // Correct function header with return type
    input [7:0] b; // Fix: Declare input with type
    begin
        xtime = {b[6:0], 1'b0} ^ (8'h1b & {8{b[7]}});
    end
endfunction

function [7:0] mul2; // Correct function header with return type
    input [7:0] b; // Fix: Declare input with type
    begin
        mul2 = xtime(b);
    end
endfunction

function [7:0] mul3; // Correct function header with return type
    input [7:0] b; // Fix: Declare input with type
    begin
        mul3 = mul2(b) ^ b;
    end
endfunction

// Step 8: Implement AddRound-Key Operation
function [127:0] add_round_key; // Correct function header with return type
    input [127:0] state, key; // Fix: Declare inputs with type
    begin
        add_round_key = state ^ key;
    end
endfunction

// Step 9: Sequential Logic for AES Operations
always @(posedge clk or posedge rst) begin
    if (rst) begin
        round_reg <= 128'd0;
    end else begin
        case(state)
            SUBBYTES: begin
                // Apply SubBytes transformation
                round_reg[127:120] <= sub_byte(state_in[127:120]);
                round_reg[119:112] <= sub_byte(state_in[119:112]);
                round_reg[111:104] <= sub_byte(state_in[111:104]);
                round_reg[103:96] <= sub_byte(state_in[103:96]);
                round_reg[95:88] <= sub_byte(state_in[95:88]);
                round_reg[87:80] <= sub_byte(state_in[87:80]);
                round_reg[79:72] <= sub_byte(state_in[79:72]);
                round_reg[71:64] <= sub_byte(state_in[71:64]);
                round_reg[63:56] <= sub_byte(state_in[63:56]);
                round_reg[55:48] <= sub_byte(state_in[55:48]);
                round_reg[47:40] <= sub_byte(state_in[47:40]);
                round_reg[39:32] <= sub_byte(state_in[39:32]);
                round_reg[31:24] <= sub_byte(state_in[31:24]);
                round_reg[23:16] <= sub_byte(state_in[23:16]);
                round_reg[15:8] <= sub_byte(state_in[15:8]);
                round_reg[7:0] <= sub_byte(state_in[7:0]);
            end
            SHIFTROWS: begin
                // Apply ShiftRows transformation
                round_reg <= shift_rows(round_reg);
            end
            MIXCOLUMNS: begin
                // Apply MixColumns transformation
                round_reg[127:96] <= mix_column(round_reg[127:96]);
                round_reg[95:64] <= mix_column(round_reg[95:64]);
                round_reg[63:32] <= mix_column(round_reg[63:32]);
                round_reg[31:0] <= mix_column(round_reg[31:0]);
            end
            ADDROUND: begin
                // Apply AddRound-Key transformation
                round_reg <= add_round_key(round_reg, round_key);
            end
            DONE: begin
                // Set the output when done
                state_out <= round_reg;
                done <= 1;
            end
        endcase
    end
end

endmodule
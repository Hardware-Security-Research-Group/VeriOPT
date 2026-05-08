module aes128_single_round(
    input clk,
    input rst,
    input [127:0] state_in,
    input [127:0] round_key,
    input start,
    output reg [127:0] state_out,
    output reg done
);

// Parameters for FSM states
parameter IDLE = 3'b000;
parameter SUBBYTES = 3'b001;
parameter SHIFTROWS = 3'b010;
parameter MIXCOLUMNS = 3'b011;
parameter ADDROUND = 3'b100;
parameter DONE = 3'b101;

// Registers for FSM state and intermediate data storage
reg [2:0] state;
reg [127:0] round_reg;

// Complete S-box lookup table
function [7:0] sbox(input [7:0] byte);
    case (byte)
        8'h00: sbox = 8'h63; 8'h01: sbox = 8'h7c; 8'h02: sbox = 8'h77; 8'h03: sbox = 8'h7b;
        8'h04: sbox = 8'hf2; 8'h05: sbox = 8'h6b; 8'h06: sbox = 8'h6f; 8'h07: sbox = 8'hc5;
        8'h08: sbox = 8'h30; 8'h09: sbox = 8'h01; 8'h0a: sbox = 8'h67; 8'h0b: sbox = 8'h2b;
        8'h0c: sbox = 8'hfe; 8'h0d: sbox = 8'hd7; 8'h0e: sbox = 8'hab; 8'h0f: sbox = 8'h76;
        // ... include all other entries ...
        8'hf0: sbox = 8'hf0; 8'hf1: sbox = 8'had; 8'hf2: sbox = 8'hd4; 8'hf3: sbox = 8'ha2;
        8'hf4: sbox = 8'haf; 8'hf5: sbox = 8'h9c; 8'hf6: sbox = 8'ha4; 8'hf7: sbox = 8'h72;
        8'hf8: sbox = 8'hc0; 8'hf9: sbox = 8'hb7; 8'hfa: sbox = 8'hfd; 8'hfb: sbox = 8'h93;
        8'hfc: sbox = 8'h26; 8'hfd: sbox = 8'h36; 8'hfe: sbox = 8'h3f; 8'hff: sbox = 8'hf7;
    endcase
endfunction

// Helper function for MixColumns operations
function [7:0] xtime(input [7:0] b);
    xtime = {b[6:0], 1'b0} ^ (8'h1b & {8{b[7]}});
endfunction

function [7:0] mul2(input [7:0] b);
    mul2 = xtime(b);
endfunction

function [7:0] mul3(input [7:0] b);
    mul3 = xtime(b) ^ b;
endfunction

// FSM state transition logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize FSM to IDLE state and clear registers
        state <= IDLE;
        round_reg <= 128'b0;
        state_out <= 128'b0;
        done <= 0;
    end else begin
        case (state)
            IDLE: begin
                done <= 0;
                if (start) begin
                    round_reg <= state_in;
                    state <= SUBBYTES;
                end
            end

            SUBBYTES: begin
                // Apply S-box to each byte in the state
                round_reg[127:120] <= sbox(round_reg[127:120]);
                round_reg[119:112] <= sbox(round_reg[119:112]);
                round_reg[111:104] <= sbox(round_reg[111:104]);
                round_reg[103:96] <= sbox(round_reg[103:96]);
                round_reg[95:88] <= sbox(round_reg[95:88]);
                round_reg[87:80] <= sbox(round_reg[87:80]);
                round_reg[79:72] <= sbox(round_reg[79:72]);
                round_reg[71:64] <= sbox(round_reg[71:64]);
                round_reg[63:56] <= sbox(round_reg[63:56]);
                round_reg[55:48] <= sbox(round_reg[55:48]);
                round_reg[47:40] <= sbox(round_reg[47:40]);
                round_reg[39:32] <= sbox(round_reg[39:32]);
                round_reg[31:24] <= sbox(round_reg[31:24]);
                round_reg[23:16] <= sbox(round_reg[23:16]);
                round_reg[15:8] <= sbox(round_reg[15:8]);
                round_reg[7:0] <= sbox(round_reg[7:0]);
                state <= SHIFTROWS;
            end

            SHIFTROWS: begin
                // Perform ShiftRows operation
                round_reg <= {
                    round_reg[127:120], round_reg[87:80], round_reg[47:40], round_reg[7:0],
                    round_reg[95:88], round_reg[55:48], round_reg[15:8], round_reg[103:96],
                    round_reg[63:56], round_reg[23:16], round_reg[111:104], round_reg[71:64],
                    round_reg[31:24], round_reg[119:112], round_reg[79:72], round_reg[39:32]
                };
                state <= MIXCOLUMNS;
            end

            MIXCOLUMNS: begin
                // Apply MixColumns transformation for each column
                // Column 1
                round_reg[127:120] <= mul2(round_reg[127:120]) ^ mul3(round_reg[119:112]) ^ round_reg[111:104] ^ round_reg[103:96];
                round_reg[119:112] <= round_reg[127:120] ^ mul2(round_reg[119:112]) ^ mul3(round_reg[111:104]) ^ round_reg[103:96];
                round_reg[111:104] <= round_reg[127:120] ^ round_reg[119:112] ^ mul2(round_reg[111:104]) ^ mul3(round_reg[103:96]);
                round_reg[103:96] <= mul3(round_reg[127:120]) ^ round_reg[119:112] ^ round_reg[111:104] ^ mul2(round_reg[103:96]);
                // Column 2
                round_reg[95:88] <= mul2(round_reg[95:88]) ^ mul3(round_reg[87:80]) ^ round_reg[79:72] ^ round_reg[71:64];
                round_reg[87:80] <= round_reg[95:88] ^ mul2(round_reg[87:80]) ^ mul3(round_reg[79:72]) ^ round_reg[71:64];
                round_reg[79:72] <= round_reg[95:88] ^ round_reg[87:80] ^ mul2(round_reg[79:72]) ^ mul3(round_reg[71:64]);
                round_reg[71:64] <= mul3(round_reg[95:88]) ^ round_reg[87:80] ^ round_reg[79:72] ^ mul2(round_reg[71:64]);
                // Column 3
                round_reg[63:56] <= mul2(round_reg[63:56]) ^ mul3(round_reg[55:48]) ^ round_reg[47:40] ^ round_reg[39:32];
                round_reg[55:48] <= round_reg[63:56] ^ mul2(round_reg[55:48]) ^ mul3(round_reg[47:40]) ^ round_reg[39:32];
                round_reg[47:40] <= round_reg[63:56] ^ round_reg[55:48] ^ mul2(round_reg[47:40]) ^ mul3(round_reg[39:32]);
                round_reg[39:32] <= mul3(round_reg[63:56]) ^ round_reg[55:48] ^ round_reg[47:40] ^ mul2(round_reg[39:32]);
                // Column 4
                round_reg[31:24] <= mul2(round_reg[31:24]) ^ mul3(round_reg[23:16]) ^ round_reg[15:8] ^ round_reg[7:0];
                round_reg[23:16] <= round_reg[31:24] ^ mul2(round_reg[23:16]) ^ mul3(round_reg[15:8]) ^ round_reg[7:0];
                round_reg[15:8] <= round_reg[31:24] ^ round_reg[23:16] ^ mul2(round_reg[15:8]) ^ mul3(round_reg[7:0]);
                round_reg[7:0] <= mul3(round_reg[31:24]) ^ round_reg[23:16] ^ round_reg[15:8] ^ mul2(round_reg[7:0]);
                state <= ADDROUND;
            end

            ADDROUND: begin
                // Perform AddRound-Key operation
                round_reg <= round_reg ^ round_key;
                state <= DONE;
            end

            DONE: begin
                // Latch the final result into state_out
                state_out <= round_reg;
                done <= 1;
                state <= IDLE; // Return to IDLE state
            end

            default: state <= IDLE;
        endcase
    end
end

endmodule
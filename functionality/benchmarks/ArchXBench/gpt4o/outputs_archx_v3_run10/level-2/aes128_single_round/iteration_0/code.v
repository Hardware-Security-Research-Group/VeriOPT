module aes128_single_round(
    input clk,
    input rst,
    input [127:0] state_in,
    input [127:0] round_key,
    input start,
    output reg [127:0] state_out,
    output reg done
);

// State Encoding
parameter IDLE = 3'd0;
parameter SUBBYTES = 3'd1;
parameter SHIFTROWS = 3'd2;
parameter MIXCOLUMNS = 3'd3;
parameter ADDROUND = 3'd4;
parameter DONE = 3'd5;

// Registers to hold states and intermediate results
reg [2:0] current_state, next_state;
reg [127:0] round_reg;
reg [127:0] sbox_out, shiftrows_out, mixcolumns_out;

// Helper function for GF(2^8) arithmetic
function [7:0] xtime(input [7:0] a);
    xtime = {a[6:0], 1'b0} ^ (8'h1B & {8{a[7]}});
endfunction

function [7:0] mul2(input [7:0] a);
    mul2 = xtime(a);
endfunction

function [7:0] mul3(input [7:0] a);
    mul3 = xtime(a) ^ a;
endfunction

// State Transition Logic
always @(posedge clk or negedge rst) begin
    if (!rst)
        current_state <= IDLE;
    else
        current_state <= next_state;
end

// Next State Logic
always @(*) begin
    case (current_state)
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

// State Output Logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Reset all registers
        round_reg <= 128'd0;
        sbox_out <= 128'd0;
        shiftrows_out <= 128'd0;
        mixcolumns_out <= 128'd0;
        state_out <= 128'd0;
        done <= 1'b0;
    end else begin
        case (current_state)
            IDLE: begin
                done <= 1'b0;
            end
            SUBBYTES: begin
                // Apply S-box substitution using case statement
                sbox_out <= apply_sbox(state_in);
            end
            SHIFTROWS: begin
                // Perform cyclic left shifts on rows
                shiftrows_out <= perform_shiftrows(sbox_out);
            end
            MIXCOLUMNS: begin
                // Apply GF(2^8) matrix multiplication
                mixcolumns_out <= perform_mixcolumns(shiftrows_out);
            end
            ADDROUND: begin
                // Perform bitwise XOR with round_key
                round_reg <= mixcolumns_out ^ round_key;
            end
            DONE: begin
                state_out <= round_reg;
                done <= 1'b1;
            end
        endcase
    end
end

// SubBytes: Apply S-box substitution
function [127:0] apply_sbox(input [127:0] data_in);
    reg [7:0] sbox[0:255];
    integer i;
    begin
        // Initialize S-box (complete values need to be filled)
        sbox[8'h00] = 8'h63; // Example value for 0x00
        sbox[8'h01] = 8'h7c; // Example value for 0x01
        // ... (fill in the entire S-box)
        sbox[8'hfe] = 8'h16; // Example value for 0xfe
        sbox[8'hff] = 8'h76; // Example value for 0xff
        
        for (i = 0; i < 16; i = i + 1) begin
            apply_sbox[8*i +: 8] = sbox[data_in[8*i +: 8]];
        end
    end
endfunction

// ShiftRows: Perform cyclic shifts on rows
function [127:0] perform_shiftrows(input [127:0] data_in);
    reg [127:0] tmp;
    begin
        // Row 0: No shift
        tmp[127:120] = data_in[127:120];
        tmp[119:112] = data_in[119:112];
        tmp[111:104] = data_in[111:104];
        tmp[103:96] = data_in[103:96];
        // Row 1: 1-byte left shift
        tmp[95:88] = data_in[87:80];
        tmp[87:80] = data_in[79:72];
        tmp[79:72] = data_in[71:64];
        tmp[71:64] = data_in[95:88];
        // Row 2: 2-byte left shift
        tmp[63:56] = data_in[47:40];
        tmp[55:48] = data_in[39:32];
        tmp[47:40] = data_in[63:56];
        tmp[39:32] = data_in[55:48];
        // Row 3: 3-byte left shift
        tmp[31:24] = data_in[7:0];
        tmp[23:16] = data_in[31:24];
        tmp[15:8] = data_in[23:16];
        tmp[7:0] = data_in[15:8];
        perform_shiftrows = tmp;
    end
endfunction

// MixColumns: Apply GF(2^8) matrix multiplication
function [127:0] perform_mixcolumns(input [127:0] data_in);
    reg [31:0] col_in, col_out;
    integer i;
    begin
        for (i = 0; i < 4; i = i + 1) begin
            col_in = data_in[32*i +: 32];
            col_out[31:24] = mul2(col_in[31:24]) ^ mul3(col_in[23:16]) ^ col_in[15:8] ^ col_in[7:0];
            col_out[23:16] = col_in[31:24] ^ mul2(col_in[23:16]) ^ mul3(col_in[15:8]) ^ col_in[7:0];
            col_out[15:8] = col_in[31:24] ^ col_in[23:16] ^ mul2(col_in[15:8]) ^ mul3(col_in[7:0]);
            col_out[7:0] = mul3(col_in[31:24]) ^ col_in[23:16] ^ col_in[15:8] ^ mul2(col_in[7:0]);
            perform_mixcolumns[32*i +: 32] = col_out;
        end
    end
endfunction

endmodule
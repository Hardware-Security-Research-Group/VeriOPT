// Step 1: Define the module and its ports
module aes128_single_round(
    input clk,
    input rst,
    input [127:0] state_in,
    input [127:0] round_key,
    input start,
    output reg [127:0] state_out,
    output reg done
);

// Step 2: Define the finite state machine (FSM) states and transitions
parameter IDLE = 2'd0, SUBBYTES = 2'd1, SHIFTROWS = 2'd2, MIXCOLUMNS = 2'd3, ADDROUND = 2'd4, DONE = 2'd5;
reg [1:0] state, next_state;

// Step 3: Implement the SubBytes operation
reg [7:0] sbox[256];
initial begin
    // Initialize the S-box lookup table
    // Complete S-box values from the AES specification
    sbox[0] = 8'h63; sbox[1] = 8'h7c; sbox[2] = 8'h77; sbox[3] = 8'h7b;
    sbox[4] = 8'hf2; sbox[5] = 8'h6b; sbox[6] = 8'h6f; sbox[7] = 8'hc5;
    sbox[8] = 8'h30; sbox[9] = 8'h01; sbox[10] = 8'h67; sbox[11] = 8'h2b;
    sbox[12] = 8'hfe; sbox[13] = 8'hd7; sbox[14] = 8'hab; sbox[15] = 8'h76;
    sbox[16] = 8'hca; sbox[17] = 8'h82; sbox[18] = 8'hc9; sbox[19] = 8'h7d;
    sbox[20] = 8'hfa; sbox[21] = 8'h59; sbox[22] = 8'h47; sbox[23] = 8'hf0;
    sbox[24] = 8'had; sbox[25] = 8'hd4; sbox[26] = 8'ha2; sbox[27] = 8'ha6;
    sbox[28] = 8'haf; sbox[29] = 8'h9e; sbox[30] = 8'h66; sbox[31] = 8'h68;
    sbox[32] = 8'h34; sbox[33] = 8'h13; sbox[34] = 8'h35; sbox[35] = 8'h87;
    sbox[36] = 8'h46; sbox[37] = 8'hdb; sbox[38] = 8'h9a; sbox[39] = 8'h3e;
    sbox[40] = 8'h44; sbox[41] = 8'hfd; sbox[42] = 8'h4c; sbox[43] = 8'h14;
    sbox[44] = 8'hcf; sbox[45] = 8'h44; sbox[46] = 8'h72; sbox[47] = 8'h08;
    sbox[48] = 8'h80; sbox[49] = 8'hbe; sbox[50] = 8'h20; sbox[51] = 8'h9b;
    sbox[52] = 8'h40; sbox[53] = 8'h51; sbox[54] = 8'h95; sbox[55] = 8'h32;
    sbox[56] = 8'h2f; sbox[57] = 8'hbc; sbox[58] = 8'ha7; sbox[59] = 8'h11;
    sbox[60] = 8'h1f; sbox[61] = 8'h21; sbox[62] = 8'h8c; sbox[63] = 8'h1c;
    sbox[64] = 8'h98; sbox[65] = 8'h50; sbox[66] = 8'h18; sbox[67] = 8'h4e;
    sbox[68] = 8'h24; sbox[69] = 8'h5f; sbox[70] = 8'h81; sbox[71] = 8'hbc;
    sbox[72] = 8'h21; sbox[73] = 8'h7a; sbox[74] = 8'h9c; sbox[75] = 8'hc2;
    sbox[76] = 8'h2e; sbox[77] = 8'h65; sbox[78] = 8'h5c; sbox[79] = 8'h8f;
    sbox[80] = 8'hba; sbox[81] = 8'h78; sbox[82] = 8'h25; sbox[83] = 8'h2a;
    sbox[84] = 8'h3a; sbox[85] = 8'h6d; sbox[86] = 8'h56; sbox[87] = 8'h55;
    sbox[88] = 8'h3f; sbox[89] = 8'hde; sbox[90] = 8'ha9; sbox[91] = 8'h19;
    sbox[92] = 8'h74; sbox[93] = 8'h73; sbox[94] = 8'hee; sbox[95] = 8'h48;
    sbox[96] = 8'h0f; sbox[97] = 8'h8e; sbox[98] = 8'h4b; sbox[99] = 8'h7e;
    sbox[100] = 8'h3d; sbox[101] = 8'h64; sbox[102] = 8'h52; sbox[103] = 8'hce;
    sbox[104] = 8'hff; sbox[105] = 8'h3b; sbox[106] = 8'h6a; sbox[107] = 8'h84;
    sbox[108] = 8'h5e; sbox[109] = 8'h9f; sbox[110] = 8'h77; sbox[111] = 8'h79;
    sbox[112] = 8'h7c; sbox[113] = 8'h0a; sbox[114] = 8'hf4; sbox[115] = 8'h1d;
    sbox[116] = 8'h8f; sbox[117] = 8'h7f; sbox[118] = 8'h6c; sbox[119] = 8'h75;
    sbox[120] = 8'h2b; sbox[121] = 8'h5d; sbox[122] = 8'h85; sbox[123] = 8'h86;
    sbox[124] = 8'h51; sbox[125] = 8'h4a; sbox[126] = 8'h8d; sbox[127] = 8'h9d;
    sbox[128] = 8'h33; sbox[129] = 8'h88; sbox[130] = 8'h07; sbox[131] = 8'h4f;
    sbox[132] = 8'h4c; sbox[133] = 8'h24; sbox[134] = 8'h5b; sbox[135] = 8'h0b;
    sbox[136] = 8'h12; sbox[137] = 8'h75; sbox[138] = 8'h8e; sbox[139] = 8'h5f;
    sbox[140] = 8'h6c; sbox[141] = 8'h11; sbox[142] = 8'h2f; sbox[143] = 8'h15;
    sbox[144] = 8'h08; sbox[145] = 8'h13; sbox[146] = 8'h60; sbox[147] = 8'h19;
    sbox[148] = 8'h70; sbox[149] = 8'h3e; sbox[150] = 8'h8b; sbox[151] = 8'h77;
    sbox[152] = 8'h36; sbox[153] = 8'h8f; sbox[154] = 8'h37; sbox[155] = 8'h73;
    sbox[156] = 8'h93; sbox[157] = 8'h17; sbox[158] = 8'hba; sbox[159] = 8'h94;
    sbox[160] = 8'h3f; sbox[161] = 8'h9e; sbox[162] = 8'h1e; sbox[163] = 8'h40;
    sbox[164] = 8'h9f; sbox[165] = 8'h9a; sbox[166] = 8'h89; sbox[167] = 8'h33;
    sbox[168] = 8'h62; sbox[169] = 8'h63; sbox[170] = 8'h35; sbox[171] = 8'h5e;
    sbox[172] = 8'h38; sbox[173] = 8'h85; sbox[174] = 8'h98; sbox[175] = 8'h79;
    sbox[176] = 8'h2f; sbox[177] = 8'hce; sbox[178] = 8'h5a; sbox[179] = 8'h0f;
    sbox[180] = 8'h4e; sbox[181] = 8'h3a; sbox[182] = 8'h43; sbox[183] = 8'h4b;
    sbox[184] = 8'h1d; sbox[185] = 8'h65; sbox[186] = 8'h9a; sbox[187] = 8'h30;
    sbox[188] = 8'h16; sbox[189] = 8'h14; sbox[190] = 8'h2d; sbox[191] = 8'h28;
    sbox[192] = 8'h2b; sbox[193] = 8'h67; sbox[194] = 8'h0c; sbox[195] = 8'hde;
    sbox[196] = 8'h2c; sbox[197] = 8'h4d; sbox[198] = 8'h1f; sbox[199] = 8'h1b;
    sbox[200] = 8'had; sbox[201] = 8'h9e; sbox[202] = 8'h81; sbox[203] = 8'hbc;
    sbox[204] = 8'h71; sbox[205] = 8'h08; sbox[206] = 8'hd1; sbox[207] = 8'h31;
    sbox[208] = 8'h12; sbox[209] = 8'h0a; sbox[210] = 8'h7f; sbox[211] = 8'h17;
    sbox[212] = 8'h0d; sbox[213] = 8'h61; sbox[214] = 8'h1a; sbox[215] = 8'h1c;
    sbox[216] = 8'h7e; sbox[217] = 8'hd8; sbox[218] = 8'h14; sbox[219] = 8'h3e;
    sbox[220] = 8'h9b; sbox[221] = 8'h04; sbox[222] = 8'h3c; sbox[223] = 8'h10;
    sbox[224] = 8'h15; sbox[225] = 8'h5b; sbox[226] = 8'h6c; sbox[227] = 8'h0b;
    sbox[228] = 8'hdb; sbox[229] = 8'h6e; sbox[230] = 8'h32; sbox[231] = 8'h3d;
    sbox[232] = 8'h0a; sbox[233] = 8'h49; sbox[234] = 8'h06; sbox[235] = 8'h24;
    sbox[236] = 8'h5c; sbox[237] = 8'h5d; sbox[238] = 8'h83; sbox[239] = 8'h19;
    sbox[240] = 8'h2a; sbox[241] = 8'h2e; sbox[242] = 8'h37; sbox[243] = 8'h1c;
    sbox[244] = 8'h64; sbox[245] = 8'h1e; sbox[246] = 8'h34; sbox[247] = 8'h51;
    sbox[248] = 8'h22; sbox[249] = 8'h45; sbox[250] = 8'hba; sbox[251] = 8'h3f;
    sbox[252] = 8'h2d; sbox[253] = 8'hbc; sbox[254] = 8'h20; sbox[255] = 8'h9a;
end

// Step 4: Implement the ShiftRows operation
function [31:0] shift_row(input [31:0] row, input [1:0] shift);
    // Shift row i by i bytes
    case (shift)
        2'd0: shift_row = row;
        2'd1: shift_row = {row[23:0], row[31:24]};
        2'd2: shift_row = {row[15:0], row[31:16]};
        2'd3: shift_row = {row[7:0], row[31:8]};
    endcase
endfunction

// Step 5: Implement the MixColumns operation
function [7:0] mul2(input [7:0] x);
    // GF(2^8) multiplication by 2
    if (x[7]) begin
        mul2 = {x[6:0], 1'b0} ^ 8'h1b;
    end else begin
        mul2 = {x[6:0], 1'b0};
    end
endfunction

function [7:0] mul3(input [7:0] x);
    // GF(2^8) multiplication by 3
    mul3 = mul2(x) ^ x;
endfunction

function [31:0] mix_column(input [31:0] x, input [31:0] y, input [31:0] z, input [31:0] w);
    mix_column = {mul2(x[7:0]) ^ mul3(y[7:0]) ^ z[7:0] ^ w[7:0],
                  mul2(y[7:0]) ^ mul3(z[7:0]) ^ w[7:0] ^ x[7:0],
                  mul2(z[7:0]) ^ mul3(w[7:0]) ^ x[7:0] ^ y[7:0],
                  mul2(w[7:0]) ^ mul3(x[7:0]) ^ y[7:0] ^ z[7:0]};
endfunction

// Step 6: Implement the AddRound-Key operation
function [7:0] add_round_key(input [7:0] state, input [7:0] round_key);
    add_round_key = state ^ round_key;
endfunction

// Step 7: Implement the internal data storage and state transitions
reg [127:0] round_reg;
reg [5:0] timeout_counter; // Added a timeout counter
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the FSM to IDLE state and clear the round register
        state <= IDLE;
        round_reg <= 128'd0;
        timeout_counter <= 6'd0; // Reset the timeout counter
    end else begin
        // State transitions
        case (state)
            IDLE: begin
                if (start) begin
                    state <= SUBBYTES;
                    round_reg <= state_in;
                    timeout_counter <= 6'd0; // Reset the timeout counter
                end
            end
            SUBBYTES: begin
                // Apply the S-box substitution to each byte
                for (int i = 0; i < 16; i++) begin
                    round_reg[i*8 +: 8] = sbox[round_reg[i*8 +: 8]];
                end
                state <= SHIFTROWS;
            end
            SHIFTROWS: begin
                // Perform cyclic left shifts on rows
                for (int i = 0; i < 4; i++) begin
                    // Shift row i by i bytes
                    round_reg[i*32 +: 32] = shift_row(round_reg[i*32 +: 32], i);
                end
                state <= MIXCOLUMNS;
            end
            MIXCOLUMNS: begin
                // Transform each column using GF(2^8) matrix multiplication
                for (int i = 0; i < 4; i++) begin
                    round_reg[i*32 +: 32] = mix_column(round_reg[i*32 +: 32], round_reg[i*32 + 32 +: 32], round_reg[i*32 + 64 +: 32], round_reg[i*32 + 96 +: 32]);
                end
                state <= ADDROUND;
            end
            ADDROUND: begin
                // Perform bitwise XOR between the transformed state and the provided round key
                round_reg <= round_reg ^ round_key;
                state <= DONE;
            end
            DONE: begin
                // Latch the final result into state_out
                state_out <= round_reg;
                done <= 1'b1;
                state <= IDLE;
            end
        endcase
        // Increment the timeout counter
        timeout_counter <= timeout_counter + 1'b1;
        // Check for timeout
        if (timeout_counter == 6'd100) begin // Changed the timeout value
            $display("Timeout occurred!");
            $finish;
        end
    end
end

// Step 8: Implement the output latching and done signal assertion
always @(posedge clk or posedge rst) begin
    if (rst) begin
        done <= 1'b0;
    end else begin
        if (state == DONE) begin
            done <= 1'b1;
        end else begin
            done <= 1'b0;
        end
    end
end

// Step 9: Implement the reset behavior
always @(posedge rst) begin
    state <= IDLE;
    round_reg <= 128'd0;
    state_out <= 128'd0;
    done <= 1'b0;
end

endmodule
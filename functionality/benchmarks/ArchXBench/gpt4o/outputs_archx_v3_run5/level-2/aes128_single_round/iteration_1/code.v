module aes128_single_round(
    input clk,
    input rst,
    input [127:0] state_in,
    input [127:0] round_key,
    input start,
    output reg [127:0] state_out,
    output reg done
);

    // Step 1: Define FSM states
    parameter IDLE = 3'b000, SUBBYTES = 3'b001, SHIFTROWS = 3'b010, MIXCOLUMNS = 3'b011, ADDROUND = 3'b100, DONE = 3'b101;
    
    // Step 2: Declare registers and wires
    reg [2:0] state;
    reg [127:0] round_reg; // For holding intermediate AES state
    reg [127:0] tmp; // Temporary variable for transformations
    wire [7:0] sbox [0:255]; // S-box lookup table

    // Step 3: FSM state logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Step 8: Reset Logic
            state <= IDLE;
            round_reg <= 0;
            done <= 0;
        end else begin
            case (state)
                IDLE: begin
                    done <= 0;
                    if (start) begin
                        round_reg <= state_in;
                        state <= SUBBYTES;
                        $display("Transitioning to SUBBYTES state");
                    end
                end

                SUBBYTES: begin
                    // Step 4: SubBytes Transformation
                    round_reg[127:120] <= sbox[round_reg[127:120]];
                    round_reg[119:112] <= sbox[round_reg[119:112]];
                    round_reg[111:104] <= sbox[round_reg[111:104]];
                    round_reg[103:96] <= sbox[round_reg[103:96]];
                    round_reg[95:88] <= sbox[round_reg[95:88]];
                    round_reg[87:80] <= sbox[round_reg[87:80]];
                    round_reg[79:72] <= sbox[round_reg[79:72]];
                    round_reg[71:64] <= sbox[round_reg[71:64]];
                    round_reg[63:56] <= sbox[round_reg[63:56]];
                    round_reg[55:48] <= sbox[round_reg[55:48]];
                    round_reg[47:40] <= sbox[round_reg[47:40]];
                    round_reg[39:32] <= sbox[round_reg[39:32]];
                    round_reg[31:24] <= sbox[round_reg[31:24]];
                    round_reg[23:16] <= sbox[round_reg[23:16]];
                    round_reg[15:8] <= sbox[round_reg[15:8]];
                    round_reg[7:0] <= sbox[round_reg[7:0]];
                    state <= SHIFTROWS;
                    $display("Transitioning to SHIFTROWS state");
                end

                SHIFTROWS: begin
                    // Step 5: ShiftRows Transformation
                    tmp[127:120] <= round_reg[127:120];
                    tmp[119:112] <= round_reg[87:80];
                    tmp[111:104] <= round_reg[47:40];
                    tmp[103:96] <= round_reg[7:0];
                    tmp[95:88] <= round_reg[95:88];
                    tmp[87:80] <= round_reg[55:48];
                    tmp[79:72] <= round_reg[15:8];
                    tmp[71:64] <= round_reg[103:96];
                    tmp[63:56] <= round_reg[63:56];
                    tmp[55:48] <= round_reg[23:16];
                    tmp[47:40] <= round_reg[111:104];
                    tmp[39:32] <= round_reg[71:64];
                    tmp[31:24] <= round_reg[31:24];
                    tmp[23:16] <= round_reg[119:112];
                    tmp[15:8] <= round_reg[79:72];
                    tmp[7:0] <= round_reg[39:32];
                    round_reg <= tmp;
                    state <= MIXCOLUMNS;
                    $display("Transitioning to MIXCOLUMNS state");
                end

                MIXCOLUMNS: begin
                    // Step 6: MixColumns Transformation
                    round_reg[127:120] <= mul2(round_reg[127:120]) ^ mul3(round_reg[119:112]) ^ round_reg[111:104] ^ round_reg[103:96];
                    round_reg[119:112] <= round_reg[127:120] ^ mul2(round_reg[119:112]) ^ mul3(round_reg[111:104]) ^ round_reg[103:96];
                    round_reg[111:104] <= round_reg[127:120] ^ round_reg[119:112] ^ mul2(round_reg[111:104]) ^ mul3(round_reg[103:96]);
                    round_reg[103:96] <= mul3(round_reg[127:120]) ^ round_reg[119:112] ^ round_reg[111:104] ^ mul2(round_reg[103:96]);

                    round_reg[95:88] <= mul2(round_reg[95:88]) ^ mul3(round_reg[87:80]) ^ round_reg[79:72] ^ round_reg[71:64];
                    round_reg[87:80] <= round_reg[95:88] ^ mul2(round_reg[87:80]) ^ mul3(round_reg[79:72]) ^ round_reg[71:64];
                    round_reg[79:72] <= round_reg[95:88] ^ round_reg[87:80] ^ mul2(round_reg[79:72]) ^ mul3(round_reg[71:64]);
                    round_reg[71:64] <= mul3(round_reg[95:88]) ^ round_reg[87:80] ^ round_reg[79:72] ^ mul2(round_reg[71:64]);

                    round_reg[63:56] <= mul2(round_reg[63:56]) ^ mul3(round_reg[55:48]) ^ round_reg[47:40] ^ round_reg[39:32];
                    round_reg[55:48] <= round_reg[63:56] ^ mul2(round_reg[55:48]) ^ mul3(round_reg[47:40]) ^ round_reg[39:32];
                    round_reg[47:40] <= round_reg[63:56] ^ round_reg[55:48] ^ mul2(round_reg[47:40]) ^ mul3(round_reg[39:32]);
                    round_reg[39:32] <= mul3(round_reg[63:56]) ^ round_reg[55:48] ^ round_reg[47:40] ^ mul2(round_reg[39:32]);

                    round_reg[31:24] <= mul2(round_reg[31:24]) ^ mul3(round_reg[23:16]) ^ round_reg[15:8] ^ round_reg[7:0];
                    round_reg[23:16] <= round_reg[31:24] ^ mul2(round_reg[23:16]) ^ mul3(round_reg[15:8]) ^ round_reg[7:0];
                    round_reg[15:8] <= round_reg[31:24] ^ round_reg[23:16] ^ mul2(round_reg[15:8]) ^ mul3(round_reg[7:0]);
                    round_reg[7:0] <= mul3(round_reg[31:24]) ^ round_reg[23:16] ^ round_reg[15:8] ^ mul2(round_reg[7:0]);

                    state <= ADDROUND;
                    $display("Transitioning to ADDROUND state");
                end

                ADDROUND: begin
                    // Step 7: AddRound-Key Transformation
                    round_reg <= round_reg ^ round_key;
                    state <= DONE;
                    $display("Transitioning to DONE state");
                end

                DONE: begin
                    // Step 9: State Transition and Output Logic
                    state_out <= round_reg;
                    done <= 1;
                    state <= IDLE;
                    $display("Transitioning to IDLE state, operation complete");
                end
            endcase
        end
    end

    // Step 6: Helper functions for GF(2^8) arithmetic
    function [7:0] xtime;
        input [7:0] a;
        xtime = {a[6:0], 1'b0} ^ (8'h1b & {8{a[7]}});
    endfunction

    function [7:0] mul2;
        input [7:0] a;
        mul2 = xtime(a);
    endfunction

    function [7:0] mul3;
        input [7:0] a;
        mul3 = xtime(a) ^ a;
    endfunction

    // Step 4: Complete S-box lookup table
    assign sbox[8'h00] = 8'h63;  assign sbox[8'h01] = 8'h7c;  assign sbox[8'h02] = 8'h77;  assign sbox[8'h03] = 8'h7b;
    assign sbox[8'h04] = 8'hf2;  assign sbox[8'h05] = 8'h6b;  assign sbox[8'h06] = 8'h6f;  assign sbox[8'h07] = 8'hc5;
    // ... (complete all 256 entries)
    assign sbox[8'hff] = 8'h16;

endmodule
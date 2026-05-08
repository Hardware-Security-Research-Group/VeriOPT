module aes128_single_round (
    input clk,
    input rst,
    input [127:0] state_in,
    input [127:0] round_key,
    input start,
    output reg [127:0] state_out,
    output reg done
);

    // Define parameters for FSM states
    parameter IDLE = 3'd0, SUBBYTES = 3'd1, SHIFTROWS = 3'd2, MIXCOLUMNS = 3'd3, ADDROUND = 3'd4, DONE = 3'd5;
    
    // Internal registers
    reg [127:0] state_reg, round_reg;
    reg [2:0] fsm_state;
    reg done_reg;

    // S-box lookup table for SubBytes operation
    reg [7:0] sbox [0:255];
    initial begin
        // Initialize S-box here with the 256-entry lookup table
        // For example: sbox[0] = 8'h63; sbox[1] = 8'h7c; etc.
    end

    // Initialize FSM and registers on reset
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // (Step 2) Initialize FSM state and internal registers
            fsm_state <= IDLE;
            state_reg <= 128'd0;
            round_reg <= 128'd0;
            done_reg <= 1'b0;
        end else begin
            // FSM state transitions
            case (fsm_state)
                IDLE: if (start) begin
                    // (Step 3) Transition from IDLE to SUBBYTES
                    fsm_state <= SUBBYTES;
                    state_reg <= state_in;
                end
                SUBBYTES: begin
                    // (Step 3) Apply S-box substitution
                    round_reg[127:120] <= sbox[state_reg[127:120]];
                    round_reg[119:112] <= sbox[state_reg[119:112]];
                    round_reg[111:104] <= sbox[state_reg[111:104]];
                    round_reg[103:96] <= sbox[state_reg[103:96]];
                    round_reg[95:88] <= sbox[state_reg[95:88]];
                    round_reg[87:80] <= sbox[state_reg[87:80]];
                    round_reg[79:72] <= sbox[state_reg[79:72]];
                    round_reg[71:64] <= sbox[state_reg[71:64]];
                    round_reg[63:56] <= sbox[state_reg[63:56]];
                    round_reg[55:48] <= sbox[state_reg[55:48]];
                    round_reg[47:40] <= sbox[state_reg[47:40]];
                    round_reg[39:32] <= sbox[state_reg[39:32]];
                    round_reg[31:24] <= sbox[state_reg[31:24]];
                    round_reg[23:16] <= sbox[state_reg[23:16]];
                    round_reg[15:8] <= sbox[state_reg[15:8]];
                    round_reg[7:0] <= sbox[state_reg[7:0]];
                    fsm_state <= SHIFTROWS;
                end
                SHIFTROWS: begin
                    // (Step 4) Perform cyclic left shifts on rows
                    round_reg <= {
                        round_reg[127:120], round_reg[87:80], round_reg[47:40], round_reg[7:0], // Row 0
                        round_reg[95:88], round_reg[55:48], round_reg[15:8], round_reg[103:96], // Row 1
                        round_reg[63:56], round_reg[23:16], round_reg[111:104], round_reg[71:64], // Row 2
                        round_reg[31:24], round_reg[119:112], round_reg[79:72], round_reg[39:32]  // Row 3
                    };
                    fsm_state <= MIXCOLUMNS;
                end
                MIXCOLUMNS: begin
                    // (Step 5) Apply MixColumns transformation
                    round_reg[127:120] <= mix_column(round_reg[127:120], round_reg[95:88], round_reg[63:56], round_reg[31:24]);
                    round_reg[119:112] <= mix_column(round_reg[119:112], round_reg[87:80], round_reg[55:48], round_reg[23:16]);
                    round_reg[111:104] <= mix_column(round_reg[111:104], round_reg[79:72], round_reg[47:40], round_reg[15:8]);
                    round_reg[103:96] <= mix_column(round_reg[103:96], round_reg[71:64], round_reg[39:32], round_reg[7:0]);
                    fsm_state <= ADDROUND;
                end
                ADDROUND: begin
                    // (Step 6) Perform AddRound-Key
                    round_reg <= round_reg ^ round_key;
                    fsm_state <= DONE;
                end
                DONE: begin
                    // (Step 7) Latch result and indicate done
                    state_out <= round_reg;
                    done_reg <= 1'b1;
                    fsm_state <= IDLE;
                end
            endcase
        end
    end

    // Helper function for MixColumns transformation
    function [7:0] mix_column(input [7:0] a, input [7:0] b, input [7:0] c, input [7:0] d);
        mix_column = mul2(a) ^ mul3(b) ^ c ^ d;
    endfunction

    // Helper function for GF(2^8) multiplication by 2
    function [7:0] mul2(input [7:0] byte);
        mul2 = (byte << 1) ^ ((byte[7]) ? 8'h1b : 8'h00);
    endfunction

    // Helper function for GF(2^8) multiplication by 3
    function [7:0] mul3(input [7:0] byte);
        mul3 = mul2(byte) ^ byte;
    endfunction

endmodule
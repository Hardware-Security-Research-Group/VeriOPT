// AES-128 Single Round Encryption Module
module aes128_single_round(
    input clk,
    input rst,
    input [127:0] state_in,
    input [127:0] round_key,
    input start,
    output reg [127:0] state_out,
    output reg done
);

    // Define FSM states
    parameter IDLE = 3'd0,
              SUBBYTES = 3'd1,
              SHIFTROWS = 3'd2,
              MIXCOLUMNS = 3'd3,
              ADDROUND = 3'd4,
              DONE = 3'd5;

    reg [2:0] state_reg; // FSM state register
    reg [127:0] round_reg; // Register for intermediate state

    // Step 3: Reset Logic
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            state_reg <= IDLE;
            round_reg <= 128'd0;
            done <= 1'b0;
        end else begin
            case (state_reg)
                // Step 4: FSM State Transitions
                IDLE: begin
                    if (start) begin
                        round_reg <= state_in;
                        state_reg <= SUBBYTES;
                    end
                end

                SUBBYTES: begin
                    // Step 5: SubBytes Transformation
                    round_reg <= sub_bytes(round_reg);
                    state_reg <= SHIFTROWS;
                end

                SHIFTROWS: begin
                    // Step 6: ShiftRows Transformation
                    round_reg <= shift_rows(round_reg);
                    state_reg <= MIXCOLUMNS;
                end

                MIXCOLUMNS: begin
                    // Step 7: MixColumns Transformation
                    round_reg <= mix_columns(round_reg);
                    state_reg <= ADDROUND;
                end

                ADDROUND: begin
                    // Step 8: AddRound-Key Transformation
                    round_reg <= round_reg ^ round_key;
                    state_reg <= DONE;
                end

                DONE: begin
                    // Step 9: Output Logic
                    state_out <= round_reg;
                    done <= 1'b1;
                    state_reg <= IDLE;
                end

            endcase
        end
    end

    // Helper Modules and Functions

    // SubBytes transformation using S-box
    function [127:0] sub_bytes(input [127:0] data);
        integer i;
        reg [127:0] result;  // Using a unique name for the result
        for (i = 0; i < 16; i = i + 1) begin
            result[(i + 1) * 8 - 1 -: 8] = sbox(data[(i + 1) * 8 - 1 -: 8]);
        end
        sub_bytes = result;  // Return the processed data
    endfunction

    // S-box lookup function
    function [7:0] sbox;
        input [7:0] byte;
        begin
            case (byte)
                // Complete S-box entries (add all necessary entries)
                8'h00: sbox = 8'h63;
                8'h01: sbox = 8'h7c;
                8'h02: sbox = 8'h77;
                8'h03: sbox = 8'h7b;
                // Add all other S-box entries here...
                default: sbox = byte; // Default case
            endcase
        end
    endfunction

    // ShiftRows transformation
    function [127:0] shift_rows(input [127:0] data);
        reg [127:0] temp;  // Using a packed array to handle data
        // Rearrange data into 4x4 matrix for row shifts
        temp[127:120] = data[127:120];
        temp[119:112] = data[87:80];
        temp[111:104] = data[47:40];
        temp[103:96] = data[7:0];

        temp[95:88] = data[95:88];
        temp[87:80] = data[55:48];
        temp[79:72] = data[15:8];
        temp[71:64] = data[103:96];

        temp[63:56] = data[63:56];
        temp[55:48] = data[23:16];
        temp[47:40] = data[111:104];
        temp[39:32] = data[71:64];

        temp[31:24] = data[31:24];
        temp[23:16] = data[119:112];
        temp[15:8] = data[79:72];
        temp[7:0] = data[39:32];

        shift_rows = temp;  // Return the processed data
    endfunction

    // MixColumns transformation
    function [127:0] mix_columns(input [127:0] data);
        reg [7:0] a, b, c, d;
        reg [127:0] result;  // Using a packed array to handle data
        integer i;

        // Process each column
        for (i = 0; i < 4; i = i + 1) begin
            a = data[i*32 +: 8];
            b = data[i*32 + 8 +: 8];
            c = data[i*32 + 16 +: 8];
            d = data[i*32 + 24 +: 8];

            result[i*32 +: 8]     = mul2(a) ^ mul3(b) ^ c ^ d;
            result[i*32 + 8 +: 8] = a ^ mul2(b) ^ mul3(c) ^ d;
            result[i*32 + 16 +: 8] = a ^ b ^ mul2(c) ^ mul3(d);
            result[i*32 + 24 +: 8] = mul3(a) ^ b ^ c ^ mul2(d);
        end

        mix_columns = result;  // Return the processed data
    endfunction

    // GF(2^8) multiplication by 2
    function [7:0] mul2;
        input [7:0] byte;
        begin
            mul2 = (byte << 1) ^ ((byte[7]) ? 8'h1b : 8'h00);
        end
    endfunction

    // GF(2^8) multiplication by 3
    function [7:0] mul3;
        input [7:0] byte;
        begin
            mul3 = mul2(byte) ^ byte;
        end
    endfunction

endmodule
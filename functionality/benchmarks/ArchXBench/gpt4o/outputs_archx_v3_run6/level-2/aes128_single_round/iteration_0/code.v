`timescale 1ns/1ns

// Helper function for GF(2^8) multiplication by 2
function [7:0] xtime;
    input [7:0] x;
    begin
        xtime = {x[6:0], 1'b0} ^ (8'h1b & {8{x[7]}});
    end
endfunction

// Helper function for GF(2^8) multiplication by 2
function [7:0] mul2;
    input [7:0] x;
    begin
        mul2 = xtime(x);
    end
endfunction

// Helper function for GF(2^8) multiplication by 3
function [7:0] mul3;
    input [7:0] x;
    begin
        mul3 = xtime(x) ^ x;
    end
endfunction

module aes128_single_round(
    input clk,
    input rst,
    input [127:0] state_in,
    input [127:0] round_key,
    input start,
    output reg [127:0] state_out,
    output reg done
);

    // Define the FSM states
    parameter IDLE = 3'd0, SUBBYTES = 3'd1, SHIFTROWS = 3'd2, MIXCOLUMNS = 3'd3, ADDROUND = 3'd4, DONE = 3'd5;

    // Registers and wires
    reg [2:0] current_state, next_state; // State registers
    reg [127:0] round_reg; // Register to hold intermediate state data
    reg [7:0] sbox [0:255]; // S-box lookup table
    reg [7:0] b [0:15]; // Temporary array for 4x4 byte matrix
    reg [7:0] tmp [0:15]; // Temporary array for intermediate results

    // S-box Initialization
    initial begin
        // Initialize the S-box with predefined values
        $readmemh("sbox.mem", sbox);
    end

    // Reset logic and state transition
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            current_state <= IDLE;
            done <= 0;
            state_out <= 0;
            round_reg <= 0;
        end else begin
            current_state <= next_state;
        end
    end

    // FSM state transitions
    always @(*) begin
        case (current_state)
            IDLE: begin
                if (start) next_state = SUBBYTES;
                else next_state = IDLE;
            end
            SUBBYTES: next_state = SHIFTROWS;
            SHIFTROWS: next_state = MIXCOLUMNS;
            MIXCOLUMNS: next_state = ADDROUND;
            ADDROUND: next_state = DONE;
            DONE: next_state = IDLE;
            default: next_state = IDLE;
        endcase
    end

    // Sequential operations based on FSM state
    always @(posedge clk) begin
        case (current_state)
            SUBBYTES: begin
                // Apply S-box substitution
                for (int i = 0; i < 16; i = i + 1)
                    b[i] <= sbox[round_reg[8*i +: 8]];
            end
            SHIFTROWS: begin
                // Perform cyclic left shifts on rows
                tmp[0] <= b[0]; tmp[1] <= b[5]; tmp[2] <= b[10]; tmp[3] <= b[15];
                tmp[4] <= b[4]; tmp[5] <= b[9]; tmp[6] <= b[14]; tmp[7] <= b[3];
                tmp[8] <= b[8]; tmp[9] <= b[13]; tmp[10] <= b[2]; tmp[11] <= b[7];
                tmp[12] <= b[12]; tmp[13] <= b[1]; tmp[14] <= b[6]; tmp[15] <= b[11];
            end
            MIXCOLUMNS: begin
                // Transform each column using GF(2^8) arithmetic
                for (int i = 0; i < 4; i = i + 1) begin
                    b[4*i] <= mul2(tmp[4*i]) ^ mul3(tmp[4*i+1]) ^ tmp[4*i+2] ^ tmp[4*i+3];
                    b[4*i+1] <= tmp[4*i] ^ mul2(tmp[4*i+1]) ^ mul3(tmp[4*i+2]) ^ tmp[4*i+3];
                    b[4*i+2] <= tmp[4*i] ^ tmp[4*i+1] ^ mul2(tmp[4*i+2]) ^ mul3(tmp[4*i+3]);
                    b[4*i+3] <= mul3(tmp[4*i]) ^ tmp[4*i+1] ^ tmp[4*i+2] ^ mul2(tmp[4*i+3]);
                end
            end
            ADDROUND: begin
                // Perform bitwise XOR between transformed state and round key
                round_reg <= {b[0], b[1], b[2], b[3], b[4], b[5], b[6], b[7], b[8], b[9], b[10], b[11], b[12], b[13], b[14], b[15]} ^ round_key;
            end
            DONE: begin
                // Latch the final result into state_out
                state_out <= round_reg;
                done <= 1;
            end
        endcase
    end

    // Reset done signal when leaving DONE state
    always @(negedge clk) begin
        if (current_state == DONE) begin
            done <= 0;
        end
    end

endmodule
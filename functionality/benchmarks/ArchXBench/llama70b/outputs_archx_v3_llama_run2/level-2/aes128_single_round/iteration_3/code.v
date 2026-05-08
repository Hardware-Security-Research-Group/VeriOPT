// Step 1: Define the Finite State Machine (FSM) States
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
parameter IDLE = 2'd0;
parameter SUBBYTES = 2'd1;
parameter SHIFTROWS = 2'd2;
parameter MIXCOLUMNS = 2'd3;
parameter ADDROUND = 2'd4;
parameter DONE_STATE = 2'd5;

// Define the state register
reg [1:0] state;

// Step 2: Implement the SubBytes Operation
// Define the S-box lookup table
reg [7:0] sbox[256];

// Initialize the S-box lookup table
initial begin
    // Initialize the S-box lookup table
    for (int i = 0; i < 256; i++) begin
        // Calculate the S-box value for each byte
        sbox[i] = {4'h6, 4'h4, 4'hC, 4'h5, 4'h0, 4'h7, 4'h2, 4'hE, 
                    4'h1, 4'h6, 4'h8, 4'hD, 4'h7, 4'h1, 4'h5, 4'h8};
        if (i > 15) begin
            // Shift the S-box value for each byte
            sbox[i] = {sbox[i-16][3:0], sbox[i-16][7:4]};
        end
    end
end

// Step 3: Implement the ShiftRows Operation
// Define the temporary array for shifted rows
reg [7:0] shifted_rows[16];

// Step 4: Implement the MixColumns Operation
// Define the helper functions for GF(2^8) arithmetic operations
function [7:0] xtime;
    input [7:0] a;
    begin
        xtime = (a << 1) ^ (a[7]? 8'h11b : 8'h00);
    end
endfunction

function [7:0] mul2;
    input [7:0] a;
    begin
        mul2 = xtime(a);
    end
endfunction

function [7:0] mul3;
    input [7:0] a;
    begin
        mul3 = xtime(a) ^ a;
    end
endfunction

// Define the temporary array for mixed columns
reg [7:0] mixed_columns[16];

// Step 5: Implement the AddRound-Key Operation
// Define the temporary array for the result
reg [7:0] result[16];

// Step 6: Implement the FSM Control Logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Reset the internal registers and signals
        state <= IDLE; // Reset the state register
        state_out <= 128'd0; // Reset the state_out register
        done <= 1'b0; // Reset the done signal
    end else begin
        case (state)
            IDLE: begin
                // Check if the start signal is asserted
                if (start) begin
                    // Transition to the SUBBYTES state
                    state <= SUBBYTES;
                end
            end
            SUBBYTES: begin
                // Perform the SubBytes operation
                for (int i = 0; i < 16; i++) begin
                    // Use the S-box lookup table
                    shifted_rows[i] <= sbox[state_in[8*i +: 8]];
                end
                // Transition to the SHIFTROWS state
                state <= SHIFTROWS;
            end
            SHIFTROWS: begin
                // Perform the ShiftRows operation
                for (int i = 0; i < 4; i++) begin
                    // Shift the rows
                    for (int j = 0; j < 4; j++) begin
                        mixed_columns[i*4 + j] <= shifted_rows[(i*4 + j + i) % 16];
                    end
                end
                // Transition to the MIXCOLUMNS state
                state <= MIXCOLUMNS;
            end
            MIXCOLUMNS: begin
                // Perform the MixColumns operation
                for (int i = 0; i < 4; i++) begin
                    // Calculate the mixed columns
                    result[i*4 + 0] <= mul2(mixed_columns[i*4 + 0]) ^ mul3(mixed_columns[i*4 + 1]) ^ mixed_columns[i*4 + 2] ^ mixed_columns[i*4 + 3];
                    result[i*4 + 1] <= mixed_columns[i*4 + 0] ^ mul2(mixed_columns[i*4 + 1]) ^ mul3(mixed_columns[i*4 + 2]) ^ mixed_columns[i*4 + 3];
                    result[i*4 + 2] <= mixed_columns[i*4 + 0] ^ mixed_columns[i*4 + 1] ^ mul2(mixed_columns[i*4 + 2]) ^ mul3(mixed_columns[i*4 + 3]);
                    result[i*4 + 3] <= mul3(mixed_columns[i*4 + 0]) ^ mixed_columns[i*4 + 1] ^ mixed_columns[i*4 + 2] ^ mul2(mixed_columns[i*4 + 3]);
                end
                // Transition to the ADDROUND state
                state <= ADDROUND;
            end
            ADDROUND: begin
                // Perform the AddRound-Key operation
                for (int i = 0; i < 16; i++) begin
                    // Perform bitwise XOR with the round key
                    state_out[8*i +: 8] <= result[i] ^ round_key[8*i +: 8];
                end
                // Transition to the DONE_STATE
                state <= DONE_STATE;
            end
            DONE_STATE: begin
                // Assert the done signal
                done <= 1'b1;
                // Transition to the IDLE state
                state <= IDLE;
            end
        endcase
    end
end

// Step 7: Implement the Data Storage and Output
// Store the final result in the state_out register
always @(posedge clk) begin
    if (state == DONE_STATE) begin
        // Latch the final result
        state_out <= state_out;
    end
end

// Step 8: Implement the Reset Logic
// Reset the output signals on reset
always @(negedge rst) begin
    // Reset the output signals
    done <= 1'b0;
    state_out <= 128'd0;
end

endmodule
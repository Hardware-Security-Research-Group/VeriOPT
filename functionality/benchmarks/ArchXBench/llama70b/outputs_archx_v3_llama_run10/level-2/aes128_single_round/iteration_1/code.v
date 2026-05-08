// Define the module and its ports
module aes128_single_round(
    input clk,
    input rst,
    input [127:0] state_in,
    input [127:0] round_key,
    input start,
    output reg [127:0] state_out,
    output reg done
);

// Define the Finite State Machine (FSM) states and transitions
parameter IDLE = 3'b000;
parameter SUBBYTES = 3'b001;
parameter SHIFTROWS = 3'b010;
parameter MIXCOLUMNS = 3'b011;
parameter ADDROUND = 3'b100;
parameter DONE = 3'b101;

reg [2:0] state;
reg [2:0] next_state;

// Define the S-box lookup table
reg [7:0] sbox[0:255];

initial begin
    // Initialize the S-box lookup table
    sbox[0] = 8'h63;  sbox[1] = 8'h7c;  sbox[2] = 8'h77;  sbox[3] = 8'h7b;
    sbox[4] = 8'hf2;  sbox[5] = 8'h6b;  sbox[6] = 8'h6f;  sbox[7] = 8'hc5;
    sbox[8] = 8'h30;  sbox[9] = 8'h01;  sbox[10] = 8'h67;  sbox[11] = 8'h2b;
    sbox[12] = 8'hfe;  sbox[13] = 8'hd7;  sbox[14] = 8'hab;  sbox[15] = 8'h76;
    // ... (rest of the S-box initialization)
    sbox[254] = 8'h05;  sbox[255] = 8'h14;
end

// Implement the SubBytes operation
reg [7:0] b[0:15];
always @(posedge clk) begin
    if (state == SUBBYTES) begin
        // Perform S-box substitution on each byte of the input state
        for (int i = 0; i < 16; i++) begin
            b[i] = sbox[state_in[8*i +: 8]];
        end
    end
end

// Implement the ShiftRows operation
reg [7:0] tmp[0:15];
always @(posedge clk) begin
    if (state == SHIFTROWS) begin
        // Perform cyclic left shifts on each row of the state
        tmp[0] = b[0];
        tmp[1] = b[5];
        tmp[2] = b[10];
        tmp[3] = b[15];
        tmp[4] = b[4];
        tmp[5] = b[9];
        tmp[6] = b[14];
        tmp[7] = b[3];
        tmp[8] = b[8];
        tmp[9] = b[13];
        tmp[10] = b[2];
        tmp[11] = b[7];
        tmp[12] = b[12];
        tmp[13] = b[1];
        tmp[14] = b[6];
        tmp[15] = b[11];
    end
end

// Implement the MixColumns operation
reg [7:0] mix[0:15];
always @(posedge clk) begin
    if (state == MIXCOLUMNS) begin
        // Perform matrix multiplication on each column of the state
        for (int i = 0; i < 4; i++) begin
            mix[i*4] = xtime(tmp[i*4], 2) ^ xtime(tmp[i*4+1], 3) ^ tmp[i*4+2] ^ tmp[i*4+3];
            mix[i*4+1] = tmp[i*4] ^ xtime(tmp[i*4+1], 2) ^ xtime(tmp[i*4+2], 3) ^ tmp[i*4+3];
            mix[i*4+2] = tmp[i*4] ^ tmp[i*4+1] ^ xtime(tmp[i*4+2], 2) ^ xtime(tmp[i*4+3], 3);
            mix[i*4+3] = xtime(tmp[i*4], 3) ^ tmp[i*4+1] ^ tmp[i*4+2] ^ xtime(tmp[i*4+3], 2);
        end
    end
end

// Implement the AddRound-Key operation
reg [7:0] round_reg[0:15];
always @(posedge clk) begin
    if (state == ADDROUND) begin
        // Perform bitwise XOR between the transformed state and the round key
        for (int i = 0; i < 16; i++) begin
            round_reg[i] = mix[i] ^ round_key[8*i +: 8];
        end
    end
end

// Implement the FSM control logic
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        state <= IDLE;
    end else begin
        case (state)
            IDLE: begin
                if (start) begin
                    state <= SUBBYTES;
                end else begin
                    state <= IDLE;
                end
            end
            SUBBYTES: begin
                state <= SHIFTROWS;
            end
            SHIFTROWS: begin
                state <= MIXCOLUMNS;
            end
            MIXCOLUMNS: begin
                state <= ADDROUND;
            end
            ADDROUND: begin
                state <= DONE;
            end
            DONE: begin
                state <= IDLE;
            end
        endcase
    end
end

// Implement the output logic
always @(posedge clk) begin
    if (state == DONE) begin
        // Latch the final result into state_out
        state_out <= {round_reg[15], round_reg[14], round_reg[13], round_reg[12], round_reg[11], round_reg[10], round_reg[9], round_reg[8], round_reg[7], round_reg[6], round_reg[5], round_reg[4], round_reg[3], round_reg[2], round_reg[1], round_reg[0]};
        done <= 1'b1;
    end else begin
        done <= 1'b0;
    end
end

// Implement the reset logic
always @(negedge rst) begin
    state <= IDLE;
    state_out <= 128'd0;
    done <= 1'b0;
end

// Define helper functions for GF(2^8) arithmetic operations
// Fix: Modified the xtime function to correctly perform left shift and XOR operation
function reg [7:0] xtime;
    input [7:0] b;
    input [1:0] t;
    reg [7:0] temp;
    begin
        case (t)
            2'b01: begin
                temp = {b[6:0], 1'b0};
                if (b[7] == 1'b1) begin
                    temp = temp ^ 8'h1b;
                end
                xtime = temp;
            end
            2'b10: begin
                temp = {b[5:0], b[7:6]};
                if (b[7] == 1'b1) begin
                    temp = temp ^ 8'h1b;
                end
                xtime = temp;
            end
            2'b11: begin
                temp = {b[4:0], b[7:5]};
                if (b[7] == 1'b1) begin
                    temp = temp ^ 8'h1b;
                end
                xtime = temp;
            end
            default: xtime = b;
        endcase
    end
end

function reg [7:0] mul2;
    input [7:0] b;
    begin
        mul2 = xtime(b, 2'b01);
    end
endfunction

function reg [7:0] mul3;
    input [7:0] b;
    begin
        mul3 = xtime(b, 2'b01) ^ b;
    end
endfunction

endmodule
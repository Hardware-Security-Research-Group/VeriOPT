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

// Step 2: Define the internal registers and signals
reg [127:0] round_reg;
reg [3:0] state;
reg [7:0] b[3:0];
reg [7:0] tmp[3:0];
reg [7:0] s_box[255:0];

// Step 3: Implement the FSM controller
always @(posedge clk or negedge rst) begin
    // Step 3a: Reset the FSM to IDLE state
    if (!rst) begin
        state <= 4'd0; // IDLE
        round_reg <= 128'd0;
        done <= 1'b0;
    end
    // Step 3b: Transition to SUBBYTES state
    else if (state == 4'd0 && start) begin
        state <= 4'd1; // SUBBYTES
    end
    // Step 3c: Transition to SHIFTROWS state
    else if (state == 4'd1) begin
        state <= 4'd2; // SHIFTROWS
    end
    // Step 3d: Transition to MIXCOLUMNS state
    else if (state == 4'd2) begin
        state <= 4'd3; // MIXCOLUMNS
    end
    // Step 3e: Transition to ADDROUND state
    else if (state == 4'd3) begin
        state <= 4'd4; // ADDROUND
    end
    // Step 3f: Transition to DONE state
    else if (state == 4'd4) begin
        state <= 4'd5; // DONE
        done <= 1'b1;
    end
    // Step 3g: Transition back to IDLE state
    else if (state == 4'd5) begin
        state <= 4'd0; // IDLE
        done <= 1'b0;
    end
end

// Step 4: Implement the SubBytes operation
// Define the S-box
reg [7:0] s_box_value;
always @(posedge clk) begin
    // Step 4a: Initialize the S-box
    if (state == 4'd1) begin
        for (int i = 0; i < 256; i++) begin
            // Implement the S-box lookup table
            case (i)
                8'd0: s_box[i] = 8'd63;
                8'd1: s_box[i] = 8'd7;
                8'd2: s_box[i] = 8'd15;
                8'd3: s_box[i] = 8'd32;
                8'd4: s_box[i] = 8'd47;
                8'd5: s_box[i] = 8'd80;
                8'd6: s_box[i] = 8'd5;
                8'd7: s_box[i] = 8'd4;
                8'd8: s_box[i] = 8'd100;
                8'd9: s_box[i] = 8'd125;
                8'd10: s_box[i] = 8'd19;
                8'd11: s_box[i] = 8'd34;
                8'd12: s_box[i] = 8'd89;
                8'd13: s_box[i] = 8'd115;
                8'd14: s_box[i] = 8'd142;
                8'd15: s_box[i] = 8'd76;
                //... rest of the S-box values...
                default: s_box[i] = 8'd0;
            endcase
        end
        // Apply the S-box substitution to each byte
        for (int i = 0; i < 16; i++) begin
            b[i/4][i%4] = s_box[state_in[i*8 +: 8]];
        end
    end
end

// Step 5: Implement the ShiftRows operation
always @(posedge clk) begin
    // Step 5a: Perform cyclic left shifts on rows
    if (state == 4'd2) begin
        // Row 0: no shift
        tmp[0] = b[0];
        // Row 1: 1 byte shift
        tmp[1] = {b[1][1:3], b[1][0]};
        // Row 2: 2 bytes shift
        tmp[2] = {b[2][2:3], b[2][0:1]};
        // Row 3: 3 bytes shift
        tmp[3] = {b[3][3], b[3][0:2]};
        b = tmp;
    end
end

// Step 6: Implement the MixColumns operation
function [7:0] xtime;
input [7:0] a;
begin
    // Implement the xtime function
    if (a[7]) begin
        xtime = (a << 1) ^ 8'h1b;
    end else begin
        xtime = a << 1;
    end
end
endfunction

function [7:0] mul2;
input [7:0] a;
begin
    // Implement the mul2 function
    mul2 = xtime(a);
end
endfunction

function [7:0] mul3;
input [7:0] a;
begin
    // Implement the mul3 function
    mul3 = xtime(a) ^ a;
end
endfunction

always @(posedge clk) begin
    // Step 6a: Transform each column using GF(2^8) matrix multiplication
    if (state == 4'd3) begin
        for (int i = 0; i < 4; i++) begin
            // Column 0
            tmp[0] = mul2(b[0][i]) ^ mul3(b[1][i]) ^ b[2][i] ^ b[3][i];
            // Column 1
            tmp[1] = b[0][i] ^ mul2(b[1][i]) ^ mul3(b[2][i]) ^ b[3][i];
            // Column 2
            tmp[2] = b[0][i] ^ b[1][i] ^ mul2(b[2][i]) ^ mul3(b[3][i]);
            // Column 3
            tmp[3] = mul3(b[0][i]) ^ b[1][i] ^ b[2][i] ^ mul2(b[3][i]);
            b = tmp;
        end
    end
end

// Step 7: Implement the AddRound-Key operation
always @(posedge clk) begin
    // Step 7a: Perform bitwise XOR between the transformed state and the provided round key
    if (state == 4'd4) begin
        for (int i = 0; i < 16; i++) begin
            round_reg[i*8 +: 8] = b[i/4][i%4] ^ round_key[i*8 +: 8];
        end
    end
end

// Step 8: Implement the output logic
always @(posedge clk) begin
    // Step 8a: Latch the final result into state_out
    if (state == 4'd5) begin
        state_out <= round_reg;
    end
end

// Step 9: Implement the reset logic
always @(posedge clk or negedge rst) begin
    // Step 9a: Initialize all registers to zero and set the FSM to IDLE state
    if (!rst) begin
        state <= 4'd0; // IDLE
        round_reg <= 128'd0;
        done <= 1'b0;
        b <= 128'd0;
        tmp <= 128'd0;
        s_box <= 256'd0;
    end
end

endmodule
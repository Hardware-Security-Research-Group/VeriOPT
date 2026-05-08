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

// Step 2: Define the FSM states and transitions
reg [2:0] state; // 6-state FSM: IDLE, SUBBYTES, SHIFTROWS, MIXCOLUMNS, ADDROUND, DONE
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Reset to IDLE state
        state <= 3'b000;
    end else begin
        // State transitions
        case (state)
            3'b000: // IDLE
                if (start) begin
                    state <= 3'b001; // IDLE → SUBBYTES
                end else begin
                    state <= 3'b000;
                end
            3'b001: // SUBBYTES
                state <= 3'b010; // SUBBYTES → SHIFTROWS
            3'b010: // SHIFTROWS
                state <= 3'b011; // SHIFTROWS → MIXCOLUMNS
            3'b011: // MIXCOLUMNS
                state <= 3'b100; // MIXCOLUMNS → ADDROUND
            3'b100: // ADDROUND
                state <= 3'b101; // ADDROUND → DONE
            3'b101: // DONE
                state <= 3'b000; // DONE → IDLE
            default:
                state <= 3'b000; // Default to IDLE state
        endcase
    end
end

// Step 3: Implement the SubBytes operation
reg [127:0] subbytes_out;
always @(*) begin
    // Apply S-box substitution to each byte
    for (int i = 0; i < 16; i++) begin
        subbytes_out[8*i+7:8*i] = aes_sbox(state_in[8*i+7:8*i]);
    end
end

// Helper module for S-box substitution
module aes_sbox(
    input [7:0] in,
    output reg [7:0] out
);
always @(*) begin
    out = 8'b10000000; // Default to zero
    case (in)
        8'b00000000: out = 8'b063; // S-box substitution
        8'b00000001: out = 8'b07C; // S-box substitution
        // ... Add all 256 S-box entries
        8'b11111111: out = 8'b005; // S-box substitution
        default:
            out = 8'b10000000; // Default to zero
    endcase
end
endmodule

// Step 4: Implement the ShiftRows operation
reg [127:0] shiftrows_out;
always @(*) begin
    // Perform cyclic left shifts on rows
    for (int i = 0; i < 4; i++) begin
        shiftrows_out[32*i+31:32*i] = subbytes_out[32*i+31-4*i:32*i-4*i];
    end
end

// Step 5: Implement the MixColumns operation
reg [127:0] mixcolumns_out;
always @(*) begin
    // Transform each column using GF(2^8) matrix multiplication
    for (int i = 0; i < 4; i++) begin
        mixcolumns_out[32*i+31:32*i] = (
            aes_mul2(shiftrows_out[32*i+31:32*i]) ^
            aes_mul3(shiftrows_out[32*i+23:32*i-8]) ^
            shiftrows_out[32*i+15:32*i-16] ^
            shiftrows_out[32*i+7:32*i-24]
        );
    end
end

// Helper module for GF(2^8) multiplication
module aes_mul2(
    input [7:0] in,
    output reg [7:0] out
);
always @(*) begin
    out = 8'b00000000; // Default to zero
    case (in)
        8'b00000001: out = 8'b00000001; // 2^0 * x
        8'b00000010: out = 8'b00000010; // 2^1 * x
        // ... Add all 256 GF(2^8) multiplication entries
        8'b11111111: out = 8'b11111111; // 2^7 * x
        default:
            out = 8'b00000000; // Default to zero
    endcase
end
endmodule

// Helper module for GF(2^8) multiplication
module aes_mul3(
    input [7:0] in,
    output reg [7:0] out
);
always @(*) begin
    out = 8'b00000000; // Default to zero
    case (in)
        8'b00000001: out = 8'b00000001; // 3^0 * x
        8'b00000010: out = 8'b00000010; // 3^1 * x
        // ... Add all 256 GF(2^8) multiplication entries
        8'b11111111: out = 8'b11111111; // 3^7 * x
        default:
            out = 8'b00000000; // Default to zero
    endcase
end
endmodule

// Step 6: Implement the AddRound-Key operation
reg [127:0] addround_out;
always @(*) begin
    // Perform bitwise XOR between the transformed state and the provided round key
    addround_out = mixcolumns_out ^ round_key;
end

// Step 7: Implement the FSM control logic
reg [127:0] round_reg;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Reset to zero
        round_reg <= 128'b0;
    end else begin
        // Update round_reg at each state transition
        case (state)
            3'b001: // SUBBYTES
                round_reg <= subbytes_out;
            3'b010: // SHIFTROWS
                round_reg <= shiftrows_out;
            3'b011: // MIXCOLUMNS
                round_reg <= mixcolumns_out;
            3'b100: // ADDROUND
                round_reg <= addround_out;
            default:
                round_reg <= round_reg;
        endcase
    end
end

// Step 8: Implement the internal data storage and register updates
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Reset to zero
        state_out <= 128'b0;
    end else begin
        // Update state_out at DONE state
        if (state == 3'b101) begin
            state_out <= round_reg;
        end
    end
end

// Step 9: Implement the reset logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Reset to zero
        done <= 1'b0;
    end else begin
        // Update done signal at DONE state
        if (state == 3'b101) begin
            done <= 1'b1;
        end else begin
            done <= 1'b0;
        end
    end
end

endmodule
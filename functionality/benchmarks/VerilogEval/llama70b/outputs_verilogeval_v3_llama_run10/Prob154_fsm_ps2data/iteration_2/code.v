`timescale 1ns/1ns

// Step 1: Define the module interface
module TopModule(
    input clk,
    input reset,
    input [7:0] in,
    output reg [23:0] out_bytes,
    output reg done
);

// Step 2: Define the finite state machine (FSM) states
reg [1:0] state; // 2-bit state register
parameter IDLE = 2'd0, BYTE1 = 2'd1, BYTE2 = 2'd2, BYTE3 = 2'd3;

// Step 3: Implement the FSM logic
// Fix: Use separate registers to store input bytes
reg [7:0] byte1, byte2, byte3; // registers to store input bytes

always @(posedge clk or posedge reset) begin
    // Step 4: Implement the reset logic
    if (reset) begin
        state <= IDLE; // Reset state to IDLE
        out_bytes <= 24'd0; // Reset out_bytes to 0
        done <= 1'b0; // Reset done to 0
        byte1 <= 8'd0; // Reset byte1 to 0
        byte2 <= 8'd0; // Reset byte2 to 0
        byte3 <= 8'd0; // Reset byte3 to 0
    end else begin
        case (state)
            IDLE: begin
                // Fix: Check if in[3] is 1, if so, transition to BYTE1
                if (in[3] == 1'b1) begin
                    state <= BYTE1; // Transition to BYTE1
                    byte1 <= in; // Store in in byte1
                end else begin
                    state <= IDLE; // Stay in IDLE
                end
            end
            BYTE1: begin
                state <= BYTE2; // Transition to BYTE2
                byte2 <= in; // Store in in byte2
            end
            BYTE2: begin
                state <= BYTE3; // Transition to BYTE3
                byte3 <= in; // Store in in byte3
            end
            BYTE3: begin
                state <= IDLE; // Transition back to IDLE
                // Fix: Update out_bytes with the correct values
                out_bytes <= {byte1, byte2, byte3}; // Update out_bytes
                // Fix: Assert done for one clock cycle
                // Check if out_bytes is valid before asserting done
                if (out_bytes == {byte1, byte2, byte3}) begin
                    done <= 1'b1; // Assert done
                end else begin
                    done <= 1'b0; // Deassert done
                end
            end
            default: begin
                // Fix: Deassert done for all other states
                done <= 1'b0; // Deassert done
            end
        endcase
    end
end

endmodule
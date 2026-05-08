`timescale 1ns/1ns

module TopModule (
    input clk,
    input reset,
    input [7:0] in,
    output reg done
);

    // Parameters for state encoding
    parameter IDLE = 2'b00;
    parameter BYTE1 = 2'b01;
    parameter BYTE2 = 2'b10;
    parameter BYTE3 = 2'b11;

    // Registers to hold the current state
    reg [1:0] state, next_state;

    // State Transition Logic
    // Always block triggered on positive edge of clock and active high reset
    always @(posedge clk) begin
        if (reset) begin
            // Fix: Reset condition - Initialize state to IDLE and done to 0
            state <= IDLE;
            done <= 0;
        end else begin
            // Fix: Transition to the next state based on next_state logic
            state <= next_state;
            // Fix: Simplified logic for done - Set done in the cycle after BYTE3
            if (state == BYTE3) 
                done <= 1;
            else 
                done <= 0;
        end
    end

    // Next state logic based on current state and input
    always @(*) begin
        case (state)
            // IDLE State Logic
            IDLE: begin
                if (in[3] == 1)
                    next_state = BYTE1; // Transition to BYTE1 if in[3] is 1
                else
                    next_state = IDLE;  // Remain in IDLE
            end

            // BYTE1 State Logic
            BYTE1: begin
                next_state = BYTE2; // Transition to BYTE2
            end

            // BYTE2 State Logic
            BYTE2: begin
                next_state = BYTE3; // Transition to BYTE3
            end

            // BYTE3 State Logic
            BYTE3: begin
                next_state = IDLE; // Transition back to IDLE
            end

            default: begin
                next_state = IDLE; // Default case for safety
            end
        endcase
    end

endmodule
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
            // Transition to the next state
            state <= next_state;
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
                // Fix: Ensure done is 0 in IDLE
                done = 0;
            end

            // BYTE1 State Logic
            BYTE1: begin
                next_state = BYTE2; // Transition to BYTE2
                // Fix: Ensure done is 0 in BYTE1
                done = 0;
            end

            // BYTE2 State Logic
            BYTE2: begin
                next_state = BYTE3; // Transition to BYTE3
                // Fix: Ensure done is 0 in BYTE2
                done = 0;
            end

            // BYTE3 State Logic
            BYTE3: begin
                next_state = IDLE; // Transition back to IDLE
                // Fix: Signal done at the end of BYTE3 state
                done = 1;
            end

            default: begin
                next_state = IDLE; // Default case for safety
                // Fix: Default done to 0
                done = 0;
            end
        endcase
    end

endmodule
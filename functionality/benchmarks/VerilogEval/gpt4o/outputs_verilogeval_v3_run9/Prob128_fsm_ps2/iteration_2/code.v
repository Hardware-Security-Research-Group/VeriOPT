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
    reg done_flag; // Fix: Additional flag to control done timing

    // State Transition Logic
    // Always block triggered on positive edge of clock and active high reset
    always @(posedge clk) begin
        if (reset) begin
            // Fix: Reset condition - Initialize state to IDLE and done to 0
            state <= IDLE;
            done <= 0;
            done_flag <= 0; // Fix: Reset done_flag
        end else begin
            // Fix: Transition to the next state
            state <= next_state;
            // Fix: Update done based on done_flag
            done <= done_flag; 
        end
    end

    // Next state logic based on current state and input
    always @(*) begin
        done_flag = 0; // Fix: Default done_flag to 0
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
                done_flag = 1; // Fix: Assert done_flag to signal done
            end

            default: begin
                next_state = IDLE; // Default case for safety
            end
        endcase
    end

endmodule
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

    // Registers to hold the current state and edge detection
    reg [1:0] state, next_state;
    reg done_flag; // Flag to control done timing for one cycle
    reg prev_in3; // Register to hold previous value of in[3] for edge detection

    // State Transition Logic
    // Always block triggered on positive edge of clock and active high reset
    always @(posedge clk) begin
        if (reset) begin
            // Fix: Reset condition - Initialize state to IDLE and done to 0
            state <= IDLE;
            done <= 0;
            done_flag <= 0; // Fix: Reset done_flag
            prev_in3 <= 0; // Fix: Reset previous in[3] value
        end else begin
            // Fix: Transition to the next state based on next_state logic
            state <= next_state;
            // Fix: Use done_flag to control done
            done <= done_flag;
            // Fix: Capture current in[3] for edge detection in the next cycle
            prev_in3 <= in[3];
        end
    end

    // Next state logic based on current state and input
    always @(*) begin
        // Default values
        next_state = state;
        done_flag = 0; // Default done_flag to 0
        
        case (state)
            // IDLE State Logic
            IDLE: begin
                if (prev_in3 == 0 && in[3] == 1)
                    next_state = BYTE1; // Transition to BYTE1 on rising edge of in[3]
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
                done_flag = 1; // Fix: Set done_flag to assert done for one cycle
            end

            default: begin
                next_state = IDLE; // Default case for safety
            end
        endcase
    end

endmodule
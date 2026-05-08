`timescale 1ns/1ns

module TopModule (
    input clk,
    input reset,
    input [7:0] in,
    output done
);

    // Parameters for state encoding
    parameter IDLE = 2'b00;
    parameter BYTE1 = 2'b01;
    parameter BYTE2 = 2'b10;
    parameter BYTE3 = 2'b11;

    // Registers to hold the current state and done signal
    reg [1:0] state, next_state;
    reg done_reg;

    // State Transition Logic
    // Always block triggered on positive edge of clock and active high reset
    always @(posedge clk) begin
        if (reset) begin
            // Step 3: Reset condition - Transition to IDLE state
            state <= IDLE;
        end else begin
            // Step 3: Transition to next state based on current state and input
            state <= next_state;
        end
    end

    // Next state logic based on current state and input
    always @(*) begin
        case (state)
            // Step 3: IDLE State Logic
            IDLE: begin
                if (in[3] == 1)
                    next_state = BYTE1; // Transition to BYTE1 if in[3] is 1
                else
                    next_state = IDLE;  // Remain in IDLE
            end

            // Step 3: BYTE1 State Logic
            BYTE1: begin
                next_state = BYTE2; // Transition to BYTE2
            end

            // Step 3: BYTE2 State Logic
            BYTE2: begin
                next_state = BYTE3; // Transition to BYTE3
            end

            // Step 3: BYTE3 State Logic
            BYTE3: begin
                next_state = IDLE; // Transition back to IDLE
            end

            default: next_state = IDLE; // Default case for safety
        endcase
    end

    // Output Logic
    // Always block to control the done output
    always @(posedge clk) begin
        if (reset) begin
            // Step 4: Reset condition - Set done_reg to 0
            done_reg <= 0;
        end else begin
            // Step 4: Set done_reg based on state transition
            if (state == BYTE3)
                done_reg <= 1; // Signal done at the end of BYTE3 state
            else
                done_reg <= 0; // Otherwise, keep done_reg 0
        end
    end

    // Step 5: Assign the done_reg value to the done output port
    assign done = done_reg;

endmodule
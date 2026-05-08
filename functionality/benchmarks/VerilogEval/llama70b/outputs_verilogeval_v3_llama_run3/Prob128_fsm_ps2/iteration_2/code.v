module TopModule(
    input clk,
    input reset,
    input [7:0] in,
    output reg done
);

// Step 2.1: Define an enumeration of states for the FSM
parameter SEARCH = 2'b00, BYTE1 = 2'b01, BYTE2 = 2'b10, BYTE3 = 2'b11;

// Step 5.1: Use a register to keep track of the current state
reg [1:0] state;
reg [1:0] next_state;

// Step 3: Implement the state transition logic
always @(posedge clk) begin
    if (reset == 1'b1) begin
        // Step 4: Implement the reset logic
        state <= SEARCH;
        next_state <= SEARCH;
    end else begin
        // Step 3.1: In the "SEARCH" state, check if the current input byte has in[3]=1. If so, transition to the "BYTE1" state.
        if (state == SEARCH) begin
            if (in[3] == 1'b1) begin
                // Fix: Transition to BYTE1 state when in[3] is 1
                next_state <= BYTE1;
            end else begin
                next_state <= SEARCH;
            end
        // Step 3.2: In the "BYTE1" state, transition to the "BYTE2" state after receiving the first byte.
        end else if (state == BYTE1) begin
            // Fix: Transition to BYTE2 state after receiving the first byte
            next_state <= BYTE2;
        // Step 3.3: In the "BYTE2" state, transition to the "BYTE3" state after receiving the second byte.
        end else if (state == BYTE2) begin
            // Fix: Transition to BYTE3 state after receiving the second byte
            next_state <= BYTE3;
        // Step 3.4: In the "BYTE3" state, transition back to the "SEARCH" state.
        end else if (state == BYTE3) begin
            // Fix: Transition back to SEARCH state after receiving the third byte
            next_state <= SEARCH;
        end
        state <= next_state;
    end
end

// Step 6: Output the done signal
always @(posedge clk) begin
    if (reset == 1'b1) begin
        // Fix: Reset the done signal when reset is active
        done <= 1'b0;
    end else begin
        // Step 6.1: Set the done signal to 1 when the state is transitioning from BYTE3 to SEARCH.
        if (state == BYTE3 && next_state == SEARCH) begin
            // Fix: Set done to 1 when the state is transitioning from BYTE3 to SEARCH
            done <= 1'b1;
        // Step 6.2: Set the done signal to 0 in all other states.
        end else begin
            // Fix: Set done to 0 in all other states
            done <= 1'b0;
        end
    end
end

endmodule
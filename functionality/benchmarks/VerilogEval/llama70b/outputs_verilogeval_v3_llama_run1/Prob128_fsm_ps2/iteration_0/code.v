module TopModule(
    input clk,
    input reset,
    input [7:0] in,
    output reg done
);

// Step 1: Define the module and its ports
// The module is already defined above

// Step 2: Define the finite state machine (FSM) states
reg [1:0] state; // 0: IDLE, 1: BYTE1, 2: BYTE2, 3: BYTE3

// Step 3: Implement the state transition logic
always @(posedge clk or posedge reset) begin
    // Step 5: Implement the reset logic
    if (reset) begin
        state <= 2'b00; // Reset to IDLE state
        done <= 1'b0;
    end
    else begin
        case (state)
            2'b00: begin // IDLE state
                // Step 3: Transition to BYTE1 when in[3] = 1
                if (in[3] == 1'b1) begin
                    state <= 2'b01; // Transition to BYTE1
                end
                else begin
                    state <= 2'b00; // Stay in IDLE
                end
            end
            2'b01: begin // BYTE1 state
                // Step 3: Transition to BYTE2
                state <= 2'b10; // Transition to BYTE2
            end
            2'b10: begin // BYTE2 state
                // Step 3: Transition to BYTE3
                state <= 2'b11; // Transition to BYTE3
            end
            2'b11: begin // BYTE3 state
                // Step 4: Signal done in the next clock cycle
                done <= 1'b1;
                state <= 2'b00; // Transition back to IDLE
            end
            default: state <= 2'b00;
        endcase
    end
end

// Step 4: Implement the done signal logic
// The done signal logic is implemented in the state transition logic above

// Step 6: Implement the sequential logic
// The sequential logic is implemented in the always block above

// Step 7: Instantiate the module
// The module is already instantiated above

endmodule
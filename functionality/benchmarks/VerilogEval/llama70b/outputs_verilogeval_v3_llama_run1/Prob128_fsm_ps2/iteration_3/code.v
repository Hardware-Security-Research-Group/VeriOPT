module TopModule(
    input clk,
    input reset,
    input [7:0] in,
    output reg done
);

// Step 1: Define the module and its ports
// The module is already defined above

// Step 2: Define the finite state machine (FSM) states
reg [2:0] state; // 0: IDLE, 1: BYTE1, 2: BYTE2, 3: BYTE3, 4: DONE

// Step 3: Implement the state transition logic
always @(posedge clk or posedge reset) begin
    // Step 5: Implement the reset logic
    if (reset) begin
        // Fix: Reset the state and done signal when reset is high
        state <= 3'b000; // Reset to IDLE state
        done <= 1'b0;
    end
    else begin
        case (state)
            3'b000: begin // IDLE state
                // Step 3: Transition to BYTE1 when in[3] = 1
                if (in[3] == 1'b1) begin
                    // Fix: Transition to BYTE1 when in[3] = 1
                    state <= 3'b001; // Transition to BYTE1
                end
                else begin
                    state <= 3'b000; // Stay in IDLE
                end
            end
            3'b001: begin // BYTE1 state
                // Step 3: Transition to BYTE2
                state <= 3'b010; // Transition to BYTE2
            end
            3'b010: begin // BYTE2 state
                // Step 3: Transition to BYTE3
                state <= 3'b011; // Transition to BYTE3
            end
            3'b011: begin // BYTE3 state
                // Fix: Transition to DONE state after BYTE3
                state <= 3'b100; // Transition to DONE
            end
            3'b100: begin // DONE state
                // Fix: Transition back to IDLE after DONE
                state <= 3'b000; // Transition back to IDLE
                // Fix: Do not set done signal to 1 here, set it in the next clock cycle
            end
            default: state <= 3'b000;
        endcase
        // Fix: Set done signal to 1 in the next clock cycle after DONE state
        if (state == 3'b000 && state != 3'b100) begin
            // Fix: Check if previous state was DONE
            if (state == 3'b000 && done == 1'b0) begin
                // Fix: Set done signal to 1
                done <= 1'b1;
            end
            else begin
                // Fix: Reset done signal to 0
                done <= 1'b0;
            end
        end
        // Fix: Set done signal to 0 when transitioning from DONE to IDLE
        else if (state == 3'b100) begin
            // Fix: Do not set done signal to 1 here, set it in the next clock cycle
        end
    end
end

// Step 6: Implement the sequential logic
// The sequential logic is implemented in the always block above

// Step 7: Instantiate the module
// The module is already instantiated above

endmodule
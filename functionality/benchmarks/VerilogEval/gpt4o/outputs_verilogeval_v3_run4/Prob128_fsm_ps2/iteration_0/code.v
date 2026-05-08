module TopModule (
    input clk,
    input reset,
    input [7:0] in,
    output reg done
);

    // Step 2: State Declaration
    typedef enum logic [1:0] {
        IDLE = 2'b00,   // Waiting for the first byte with in[3]=1
        BYTE_1 = 2'b01, // First byte detected
        BYTE_2 = 2'b10, // Second byte detected
        BYTE_3 = 2'b11  // Third byte detected, message complete
    } state_t;

    // Step 3: Register Declaration
    state_t state;

    // Step 4: State Transition Logic
    always @(posedge clk) begin
        if (reset) begin
            // Reset condition: Set state to IDLE
            state <= IDLE;
            done <= 1'b0; // Reset the done signal
        end else begin
            // State Transitions
            case (state)
                IDLE: begin
                    // IDLE State: Wait for the first byte with in[3]=1
                    if (in[3] == 1'b1) begin
                        state <= BYTE_1;
                    end
                end
                BYTE_1: begin
                    // BYTE_1 State: Transition to BYTE_2 unconditionally
                    state <= BYTE_2;
                end
                BYTE_2: begin
                    // BYTE_2 State: Transition to BYTE_3 unconditionally
                    state <= BYTE_3;
                end
                BYTE_3: begin
                    // BYTE_3 State: Signal done and return to IDLE
                    done <= 1'b1; // Signal the end of the message
                    state <= IDLE;
                end
            endcase
        end
    end

    // Step 5: Output Logic
    always @(posedge clk) begin
        if (state == BYTE_3) begin
            // Set done high in the cycle after BYTE_3 state
            done <= 1'b1;
        end else if (reset) begin
            // Reset done signal when reset is high
            done <= 1'b0;
        end else begin
            // Clear done otherwise
            done <= 1'b0;
        end
    end

endmodule
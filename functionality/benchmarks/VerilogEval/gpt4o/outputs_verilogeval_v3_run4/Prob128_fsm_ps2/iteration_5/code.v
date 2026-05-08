module TopModule (
    input clk,
    input reset,
    input [7:0] in,
    output reg done
);

    // State Declaration
    typedef enum logic [1:0] {
        IDLE = 2'b00,   // Waiting for the first byte with in[3]=1
        BYTE_1 = 2'b01, // First byte detected
        BYTE_2 = 2'b10, // Second byte detected
        BYTE_3 = 2'b11  // Third byte detected, message complete
    } state_t;

    // Register Declaration
    state_t state;
    reg assert_done; // Intermediate signal to control done assertion

    // State Transition Logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Reset condition: Set state to IDLE and clear signals
            state <= IDLE;
            done <= 1'b0;
            assert_done <= 1'b0;
        end else begin
            // State Transitions
            case (state)
                IDLE: begin
                    // Wait for the first byte with in[3]=1
                    if (in[3] == 1'b1) begin
                        state <= BYTE_1;
                    end
                end
                BYTE_1: begin
                    // Transition to BYTE_2 unconditionally
                    state <= BYTE_2;
                end
                BYTE_2: begin
                    // Transition to BYTE_3 unconditionally
                    state <= BYTE_3;
                end
                BYTE_3: begin
                    // Signal done for one cycle and return to IDLE
                    assert_done <= 1'b1;
                    state <= IDLE;
                end
            endcase
        end
    end

    // Output Logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Ensure done is reset when reset signal is high
            done <= 1'b0;
        end else begin
            // Set done based on assert_done, then immediately clear it
            done <= assert_done;
            assert_done <= 1'b0; // Clear assert_done for the next cycle
        end
    end

endmodule
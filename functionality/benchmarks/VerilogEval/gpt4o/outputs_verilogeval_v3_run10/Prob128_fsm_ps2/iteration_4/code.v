module TopModule (
    input clk,
    input reset,
    input [7:0] in,
    output reg done
);

    // State Declaration
    parameter IDLE   = 2'b00;
    parameter BYTE_1 = 2'b01;
    parameter BYTE_2 = 2'b10;
    parameter BYTE_3 = 2'b11;

    // State Register
    reg [1:0] state, next_state;

    // State Transition Logic
    always @(posedge clk) begin
        if (reset) begin
            state <= IDLE; // Synchronous reset to IDLE state
        end else begin
            state <= next_state; // Update state to next_state
        end
    end

    // Next State Logic
    always @(*) begin
        case (state)
            IDLE: begin
                if (in[3] == 1'b1)
                    next_state = BYTE_1; // Transition to BYTE_1 if in[3] is 1
                else
                    next_state = IDLE; // Stay in IDLE otherwise
            end
            BYTE_1: begin
                if (in[3] == 1'b0)
                    next_state = BYTE_2; // Transition to BYTE_2 if in[3] is 0
                else
                    next_state = IDLE; // Return to IDLE if not valid
            end
            BYTE_2: begin
                if (in[3] == 1'b0)
                    next_state = BYTE_3; // Transition to BYTE_3 if in[3] is 0
                else
                    next_state = IDLE; // Return to IDLE if not valid
            end
            BYTE_3: begin
                next_state = IDLE; // Return to IDLE after completing message
            end
            default: begin
                next_state = IDLE; // Default case to handle unexpected states
            end
        endcase
    end

    // Output Logic: Adjusted to ensure precise timing
    always @(posedge clk) begin
        if (reset) begin
            done <= 1'b0; // Ensure done is reset correctly
        end else begin
            if (state == BYTE_3 && next_state == IDLE)
                done <= 1'b1; // Signal done when transitioning from BYTE_3 to IDLE
            else
                done <= 1'b0; // Default done to 0
        end
    end

endmodule
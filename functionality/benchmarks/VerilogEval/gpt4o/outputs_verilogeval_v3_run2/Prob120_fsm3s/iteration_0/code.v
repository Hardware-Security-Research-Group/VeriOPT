// Module Declaration
module TopModule (
    input clk,              // Clock signal
    input reset,            // Synchronous active high reset signal
    input in,               // Input signal for state transitions
    output reg out          // Output signal
);

    // State Encoding
    parameter STATE_A = 2'b00;
    parameter STATE_B = 2'b01;
    parameter STATE_C = 2'b10;
    parameter STATE_D = 2'b11;

    // Registers to hold the current and next state
    reg [1:0] current_state, next_state;

    // State Transition Logic
    always @(posedge clk) begin
        if (reset) begin
            // On reset, set the current state to STATE_A
            current_state <= STATE_A;
        end else begin
            // Otherwise, update the current state to the next state
            current_state <= next_state;
        end
    end

    // Next State Logic
    always @(*) begin
        case (current_state)
            STATE_A: begin
                // State A transitions
                if (in == 1'b0)
                    next_state = STATE_A;
                else
                    next_state = STATE_B;
            end
            STATE_B: begin
                // State B transitions
                if (in == 1'b0)
                    next_state = STATE_C;
                else
                    next_state = STATE_B;
            end
            STATE_C: begin
                // State C transitions
                if (in == 1'b0)
                    next_state = STATE_A;
                else
                    next_state = STATE_D;
            end
            STATE_D: begin
                // State D transitions
                if (in == 1'b0)
                    next_state = STATE_C;
                else
                    next_state = STATE_B;
            end
            default: begin
                // Default to STATE_A for safety
                next_state = STATE_A;
            end
        endcase
    end

    // Output Logic
    always @(*) begin
        case (current_state)
            STATE_A, STATE_B, STATE_C: begin
                // Output is 0 for states A, B, and C
                out = 1'b0;
            end
            STATE_D: begin
                // Output is 1 for state D
                out = 1'b1;
            end
            default: begin
                // Default output for safety
                out = 1'b0;
            end
        endcase
    end

endmodule
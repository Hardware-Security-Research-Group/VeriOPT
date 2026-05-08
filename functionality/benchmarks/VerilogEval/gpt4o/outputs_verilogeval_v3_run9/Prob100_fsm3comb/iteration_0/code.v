module TopModule (
    input wire in,                  // Input signal
    input wire [1:0] state,         // 2-bit input representing the current state
    output reg [1:0] next_state,    // 2-bit output representing the next state
    output reg out                  // Output signal
);

    // Implementation of the state transition logic
    always @(*) begin
        // Determine the next_state based on the current state and input 'in'
        case (state)
            2'b00: begin // State A
                if (in == 1'b0)
                    next_state = 2'b00; // Stay in A
                else
                    next_state = 2'b01; // Transition to B
            end
            2'b01: begin // State B
                if (in == 1'b0)
                    next_state = 2'b10; // Transition to C
                else
                    next_state = 2'b01; // Stay in B
            end
            2'b10: begin // State C
                if (in == 1'b0)
                    next_state = 2'b00; // Transition to A
                else
                    next_state = 2'b11; // Transition to D
            end
            2'b11: begin // State D
                if (in == 1'b0)
                    next_state = 2'b10; // Transition to C
                else
                    next_state = 2'b01; // Transition to B
            end
            default: next_state = 2'b00; // Default case for safety
        endcase
    end

    // Implementation of the output logic
    always @(*) begin
        // Determine the output 'out' based on the current state
        case (state)
            2'b00: out = 1'b0; // State A
            2'b01: out = 1'b0; // State B
            2'b10: out = 1'b0; // State C
            2'b11: out = 1'b1; // State D
            default: out = 1'b0; // Default case for safety
        endcase
    end

endmodule
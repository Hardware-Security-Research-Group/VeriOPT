module TopModule (
    input [2:0] y,  // 3-bit input for state encoding
    input w,        // 1-bit input for transitions
    output Y1       // Output representing y[1]
);

    // Step 2: State Encoding
    // Encoding is handled by input y directly as per problem statement

    // Step 3: State Registers
    // The current state is represented by input y directly from the external source.

    // Step 4: Implement Next-State Logic
    reg [2:0] next_state; // Register to hold the next state value

    always @(*) begin
        case(y)
            3'b000: // State A
                if (w == 1'b0)
                    next_state = 3'b001; // Transition to State B
                else
                    next_state = 3'b000; // Loop back to State A
            3'b001: // State B
                if (w == 1'b0)
                    next_state = 3'b010; // Transition to State C
                else
                    next_state = 3'b011; // Transition to State D
            3'b010: // State C
                if (w == 1'b0)
                    next_state = 3'b100; // Transition to State E
                else
                    next_state = 3'b011; // Transition to State D
            3'b011: // State D
                if (w == 1'b0)
                    next_state = 3'b101; // Transition to State F
                else
                    next_state = 3'b000; // Loop back to State A
            3'b100: // State E
                if (w == 1'b0)
                    next_state = 3'b100; // Loop back to State E
                else
                    next_state = 3'b011; // Transition to State D
            3'b101: // State F
                if (w == 1'b0)
                    next_state = 3'b010; // Transition to State C
                else
                    next_state = 3'b011; // Transition to State D
            default: 
                next_state = 3'b000; // Default to State A for unknown states
        endcase
    end

    // Step 5: State Update
    // Note: In this code, we assume y is driven externally, hence state update is not handled here

    // Step 6: Output Logic
    assign Y1 = y[1]; // Output Y1 is the second bit of the current state

endmodule
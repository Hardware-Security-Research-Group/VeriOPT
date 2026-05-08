module TopModule(
    input wire in,
    input wire [3:0] state,
    output reg [3:0] next_state,
    output reg out
);

    // Step 2: State Transition Logic
    always @(*) begin
        case (state)
            4'b0001: // State A
                if (in == 0)
                    next_state = 4'b0001; // Stay in A
                else
                    next_state = 4'b0010; // Move to B

            4'b0010: // State B
                if (in == 0)
                    next_state = 4'b0100; // Move to C
                else
                    next_state = 4'b0010; // Stay in B

            4'b0100: // State C
                if (in == 0)
                    next_state = 4'b0001; // Move to A
                else
                    next_state = 4'b1000; // Move to D

            4'b1000: // State D
                if (in == 0)
                    next_state = 4'b0100; // Move to C
                else
                    next_state = 4'b0010; // Move to B

            default: // Default case to handle unexpected states
                next_state = 4'b0001; // Default to state A
        endcase
    end

    // Step 3: Output Logic
    always @(*) begin
        case (state)
            4'b0001, // State A
            4'b0010, // State B
            4'b0100: // State C
                out = 0; // Output is 0 for states A, B, C

            4'b1000: // State D
                out = 1; // Output is 1 for state D

            default: // Default case to ensure out is defined
                out = 0;
        endcase
    end

endmodule
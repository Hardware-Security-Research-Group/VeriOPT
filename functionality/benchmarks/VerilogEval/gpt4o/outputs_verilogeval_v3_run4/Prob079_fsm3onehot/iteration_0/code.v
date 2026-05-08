module TopModule(
    input in,
    input [3:0] state,
    output reg [3:0] next_state,
    output reg out
);

    // State Encoding
    parameter A = 4'b0001;
    parameter B = 4'b0010;
    parameter C = 4'b0100;
    parameter D = 4'b1000;

    // Step 2: State Transition Logic
    always @(*) begin
        case (state)
            // If current state is A
            A: begin
                if (in == 0)
                    next_state = A; // Stay in A if in=0
                else
                    next_state = B; // Go to B if in=1
            end
            // If current state is B
            B: begin
                if (in == 0)
                    next_state = C; // Go to C if in=0
                else
                    next_state = B; // Stay in B if in=1
            end
            // If current state is C
            C: begin
                if (in == 0)
                    next_state = A; // Go to A if in=0
                else
                    next_state = D; // Go to D if in=1
            end
            // If current state is D
            D: begin
                if (in == 0)
                    next_state = C; // Go to C if in=0
                else
                    next_state = B; // Go to B if in=1
            end
            default: next_state = A; // Default to A
        endcase
    end

    // Step 3: Output Logic
    always @(*) begin
        case (state)
            D: out = 1; // Output is 1 when in state D
            default: out = 0; // Output is 0 for all other states
        endcase
    end

endmodule
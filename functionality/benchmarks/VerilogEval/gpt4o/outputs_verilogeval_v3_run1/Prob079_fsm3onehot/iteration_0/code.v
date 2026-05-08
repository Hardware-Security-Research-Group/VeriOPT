module TopModule (
    input wire in,            // Input signal
    input wire [3:0] state,   // Current state (one-hot encoded)
    output reg [3:0] next_state, // Next state (one-hot encoded)
    output reg out            // Output signal
);

    // State encoding using one-hot encoding
    localparam A = 4'b0001;
    localparam B = 4'b0010;
    localparam C = 4'b0100;
    localparam D = 4'b1000;

    // Step 2: State Transition Logic
    always @(*) begin
        case (state)
            A: begin
                // State A transitions
                if (in == 0)
                    next_state = A;  // Stay in A
                else
                    next_state = B;  // Move to B
            end
            B: begin
                // State B transitions
                if (in == 0)
                    next_state = C;  // Move to C
                else
                    next_state = B;  // Stay in B
            end
            C: begin
                // State C transitions
                if (in == 0)
                    next_state = A;  // Move to A
                else
                    next_state = D;  // Move to D
            end
            D: begin
                // State D transitions
                if (in == 0)
                    next_state = C;  // Move to C
                else
                    next_state = B;  // Move to B
            end
            default: begin
                // Default state handling (should not occur)
                next_state = 4'b0000; // Undefined state
            end
        endcase
    end

    // Step 3: Output Logic
    always @(*) begin
        case (state)
            A, B, C: out = 0; // Output 0 for states A, B, C
            D: out = 1;       // Output 1 for state D
            default: out = 0; // Default output
        endcase
    end

endmodule
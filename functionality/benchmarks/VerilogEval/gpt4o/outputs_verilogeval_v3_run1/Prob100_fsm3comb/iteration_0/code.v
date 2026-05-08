module TopModule(
    input wire in,
    input wire [1:0] state,
    output reg [1:0] next_state,
    output reg out
);

    // Step 2: Define parameters for state encoding
    parameter A = 2'b00;
    parameter B = 2'b01;
    parameter C = 2'b10;
    parameter D = 2'b11;

    // Step 3: Declare internal registers or wires
    // (already done by output reg declarations)

    // Step 4: Combinational logic for next state and output
    always @(*) begin
        case (state)
            // State A logic
            A: begin
                if (in == 1'b0) begin
                    next_state = A; // Transition to A
                end else begin
                    next_state = B; // Transition to B
                end
                out = 1'b0; // Output for State A
            end

            // State B logic
            B: begin
                if (in == 1'b0) begin
                    next_state = C; // Transition to C
                end else begin
                    next_state = B; // Stay in B
                end
                out = 1'b0; // Output for State B
            end

            // State C logic
            C: begin
                if (in == 1'b0) begin
                    next_state = A; // Transition to A
                end else begin
                    next_state = D; // Transition to D
                end
                out = 1'b0; // Output for State C
            end

            // State D logic
            D: begin
                if (in == 1'b0) begin
                    next_state = C; // Transition to C
                end else begin
                    next_state = B; // Transition to B
                end
                out = 1'b1; // Output for State D
            end

            // Default case to handle unexpected states
            default: begin
                next_state = A; // Default to state A
                out = 1'b0; // Default output
            end
        endcase
    end

    // Step 5: Assign the calculated next state and output
    // (Already done by the always block and reg declarations)

endmodule
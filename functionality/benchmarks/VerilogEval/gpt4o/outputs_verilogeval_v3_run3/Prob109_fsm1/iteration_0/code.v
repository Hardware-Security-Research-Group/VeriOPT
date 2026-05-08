module TopModule (
    input clk,
    input areset,
    input in,
    output reg out
);

    // Step 2: State Declaration
    parameter STATE_A = 1'b0; // Represent state A
    parameter STATE_B = 1'b1; // Represent state B

    reg state; // Register to hold the current state

    // Step 3: Asynchronous Reset Logic and Step 4: State Transition Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // If reset is high, go to state B
            state <= STATE_B;
        end else begin
            // Determine the next state based on the current state and input
            case (state)
                STATE_B: begin
                    // From state B, transition to state A on input 0, stay in B on input 1
                    if (in == 1'b0)
                        state <= STATE_A;
                    else
                        state <= STATE_B;
                end
                STATE_A: begin
                    // From state A, transition to state B on input 0, stay in A on input 1
                    if (in == 1'b0)
                        state <= STATE_B;
                    else
                        state <= STATE_A;
                end
            endcase
        end
    end

    // Step 5: Output Logic
    always @(*) begin
        // Assign the output based on the current state
        case (state)
            STATE_B: out = 1'b1; // Output 1 in state B
            STATE_A: out = 1'b0; // Output 0 in state A
            default: out = 1'b0; // Default case to avoid latches
        endcase
    end

endmodule
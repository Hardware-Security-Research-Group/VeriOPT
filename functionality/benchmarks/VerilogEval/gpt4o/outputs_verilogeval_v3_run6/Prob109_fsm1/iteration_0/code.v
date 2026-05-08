module TopModule (
    input clk,
    input areset,
    input in,
    output reg out
);

    // Step 2: Define parameters for STATE_A and STATE_B
    parameter STATE_A = 1'b0;
    parameter STATE_B = 1'b1;

    // Step 3: Declare a 1-bit register to store the current state
    reg state;

    // Step 4: State Transition Logic
    always @(posedge clk or posedge areset) begin
        // Implement asynchronous reset
        if (areset) begin
            // If areset is high, set state to STATE_B
            state <= STATE_B;
        end else begin
            // State transition logic based on current state and input
            case (state)
                STATE_B: begin
                    // If state is STATE_B
                    if (in == 1'b0)
                        state <= STATE_A; // Transition to STATE_A on input 0
                    else
                        state <= STATE_B; // Remain in STATE_B on input 1
                end
                STATE_A: begin
                    // If state is STATE_A
                    if (in == 1'b0)
                        state <= STATE_B; // Transition to STATE_B on input 0
                    else
                        state <= STATE_A; // Remain in STATE_A on input 1
                end
            endcase
        end
    end

    // Step 5: Output Logic
    always @(*) begin
        // Assign output based on the current state
        case (state)
            STATE_A: out = 1'b0; // Output is 0 in STATE_A
            STATE_B: out = 1'b1; // Output is 1 in STATE_B
        endcase
    end

endmodule
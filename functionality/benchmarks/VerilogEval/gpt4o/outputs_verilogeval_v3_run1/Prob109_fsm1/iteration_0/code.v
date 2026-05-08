module TopModule (
    input clk,         // Clock signal
    input areset,      // Asynchronous reset signal
    input in,          // Input signal
    output reg out     // Output signal
);

    // Step 1: State encoding
    parameter STATE_A = 1'b0; // State A encoding
    parameter STATE_B = 1'b1; // State B encoding

    // Step 2: Declare the current state register
    reg state; // Register to hold the current state

    // Step 3: State transition logic
    // This always block handles state transitions based on current state and input
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Asynchronous reset
            state <= STATE_B; // Reset to state B
        end else begin
            // State transition based on current state and input
            case (state)
                STATE_A: begin
                    if (in == 1'b0)
                        state <= STATE_B; // Transition from A to B on input 0
                    else
                        state <= STATE_A; // Remain in A on input 1
                end
                STATE_B: begin
                    if (in == 1'b0)
                        state <= STATE_A; // Transition from B to A on input 0
                    else
                        state <= STATE_B; // Remain in B on input 1
                end
            endcase
        end
    end

    // Step 4: Output logic
    // This always block determines the output based on the current state
    always @(*) begin
        case (state)
            STATE_A: out = 1'b0; // Output 0 in state A
            STATE_B: out = 1'b1; // Output 1 in state B
        endcase
    end

endmodule
module TopModule (
    input clk,      // Clock signal
    input areset,   // Asynchronous reset signal
    input in,       // Input signal
    output reg out  // Output signal
);

    // Step 1: State Encoding
    parameter A = 1'b0;  // State A with output 0
    parameter B = 1'b1;  // State B with output 1

    // Step 2: State Register Declaration
    reg state;  // Current state of the Moore machine

    // Step 3: State Transition Logic
    always @(posedge clk or posedge areset) begin
        // Substep 3a: Asynchronous Reset Logic
        if (areset) begin
            // Reset to state B
            state <= B;
        end else begin
            // Substep 3b: State Transition Logic
            case (state)
                B: begin
                    if (in == 1'b0)
                        state <= A;  // Transition to state A
                    else
                        state <= B;  // Remain in state B
                end
                A: begin
                    if (in == 1'b0)
                        state <= B;  // Transition to state B
                    else
                        state <= A;  // Remain in state A
                end
                default: state <= B;  // Default state handling
            endcase
        end
    end

    // Step 4: Output Logic
    always @(*) begin
        case (state)
            A: out = 1'b0;  // Output 0 in state A
            B: out = 1'b1;  // Output 1 in state B
            default: out = 1'b0;  // Default output
        endcase
    end

endmodule
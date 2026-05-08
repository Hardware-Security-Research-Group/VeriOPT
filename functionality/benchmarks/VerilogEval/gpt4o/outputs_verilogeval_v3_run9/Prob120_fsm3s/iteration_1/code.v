module TopModule (
    input clk,
    input reset,
    input in,
    output reg out
);

    // Step 2: State Encoding
    parameter STATE_A = 2'b00;
    parameter STATE_B = 2'b01;
    parameter STATE_C = 2'b10;
    parameter STATE_D = 2'b11;

    // Step 1: Declare Registers for State and Next State
    reg [1:0] state, next_state;

    // Step 3: State Register Logic with Synchronous Reset
    // Fix: Ensure the reset is synchronous, only acts on clock edge
    always @(posedge clk) begin
        if (reset) begin
            state <= STATE_A; // Synchronous reset to initial state
        end else begin
            state <= next_state; // Update to next state
        end
    end

    // Step 4: Next State Logic
    // Define state transitions based on current state and input
    always @(*) begin
        case (state)
            STATE_A: begin
                if (in)
                    next_state = STATE_B;
                else
                    next_state = STATE_A;
            end
            STATE_B: begin
                if (in)
                    next_state = STATE_B;
                else
                    next_state = STATE_C;
            end
            STATE_C: begin
                if (in)
                    next_state = STATE_D;
                else
                    next_state = STATE_A;
            end
            STATE_D: begin
                if (in)
                    next_state = STATE_B;
                else
                    next_state = STATE_C;
            end
            default: next_state = STATE_A;
        endcase
    end

    // Step 5: Output Logic
    // Fix: Ensure output is correct for each state
    always @(*) begin
        case (state)
            STATE_D: out = 1'b1; // Output is 1 in STATE_D
            default: out = 1'b0; // Output is 0 in all other states
        endcase
    end

endmodule
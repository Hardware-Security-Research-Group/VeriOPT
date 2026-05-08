module TopModule (
    input clk,
    input reset,
    input j,
    input k,
    output reg out
);

    // Step 2: Define State Parameters
    parameter OFF = 1'b0;
    parameter ON = 1'b1;

    // Step 3: Declare State Registers
    reg state, next_state;

    // Step 4: Synchronous State Transition Logic
    always @(posedge clk) begin
        if (reset) begin
            // Reset condition: set state to OFF
            state <= OFF;
        end else begin
            // Update state to the next state
            state <= next_state;
        end
    end

    // Step 5: Next State Logic
    always @(*) begin
        case (state)
            OFF: begin
                if (j)
                    next_state = ON;  // Transition from OFF to ON on j=1
                else
                    next_state = OFF; // Remain in OFF on j=0
            end
            ON: begin
                if (k)
                    next_state = OFF; // Transition from ON to OFF on k=1
                else
                    next_state = ON;  // Remain in ON on k=0
            end
            default: begin
                next_state = OFF; // Default state (shouldn't happen)
            end
        endcase
    end

    // Step 6: Output Logic
    always @(*) begin
        case (state)
            OFF: out = 1'b0; // Output 0 in OFF state
            ON:  out = 1'b1; // Output 1 in ON state
            default: out = 1'b0; // Default output
        endcase
    end

endmodule
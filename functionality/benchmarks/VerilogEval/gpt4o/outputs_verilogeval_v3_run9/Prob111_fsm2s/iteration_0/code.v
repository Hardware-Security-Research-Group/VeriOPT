module TopModule (
    input  clk,      // Clock input
    input  reset,    // Synchronous active-high reset
    input  j,        // Input j
    input  k,        // Input k
    output reg out   // Output
);

    // Parameters for the states
    parameter OFF = 1'b0;
    parameter ON = 1'b1;

    // Registers to hold the current and next state
    reg state;
    reg next_state;

    // State register logic with synchronous reset
    always @(posedge clk) begin
        if (reset) begin
            // Implementation Step 2: Reset logic
            state <= OFF; // Set state to OFF on reset
        end else begin
            state <= next_state; // Update state to next state
        end
    end

    // Next state logic
    always @(*) begin
        case (state)
            OFF: begin
                // Implementation Step 3: Next state determination for OFF state
                if (j) begin
                    next_state = ON; // Transition to ON if j is 1
                end else begin
                    next_state = OFF; // Stay in OFF if j is 0
                end
            end
            ON: begin
                // Implementation Step 3: Next state determination for ON state
                if (k) begin
                    next_state = OFF; // Transition to OFF if k is 1
                end else begin
                    next_state = ON; // Stay in ON if k is 0
                end
            end
        endcase
    end

    // Output logic for Moore state machine
    always @(*) begin
        // Implementation Step 4: Output logic based on current state
        case (state)
            OFF: out = 1'b0; // Output 0 in OFF state
            ON:  out = 1'b1; // Output 1 in ON state
        endcase
    end

endmodule
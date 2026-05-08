module TopModule (
    input clk,
    input reset,
    input j,
    input k,
    output reg out
);

    // Step 2: Define parameters for states
    parameter OFF = 1'b0;
    parameter ON  = 1'b1;

    // Step 3: Declare state registers
    reg state, next_state;

    // Step 4: State transition logic
    always @(posedge clk) begin
        if (reset) begin
            // Step 4a: Synchronous reset to OFF state
            state <= OFF;
        end else begin
            // Step 4b: Update state to next_state
            state <= next_state;
        end
    end

    // Step 5: Next state logic
    always @(*) begin
        case (state)
            OFF: begin
                // Step 5a: Transition logic when in OFF state
                if (j) begin
                    next_state = ON; // j=1, transition to ON
                end else begin
                    next_state = OFF; // j=0, stay in OFF
                end
            end
            ON: begin
                // Step 5b: Transition logic when in ON state
                if (k) begin
                    next_state = OFF; // k=1, transition to OFF
                end else begin
                    next_state = ON; // k=0, stay in ON
                end
            end
        endcase
    end

    // Step 6: Output logic
    always @(*) begin
        // Step 6a: Set output based on current state
        if (state == OFF) begin
            out = 1'b0;
        end else begin
            out = 1'b1;
        end
    end

endmodule
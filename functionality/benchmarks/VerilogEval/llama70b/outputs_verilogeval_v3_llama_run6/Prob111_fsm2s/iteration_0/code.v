// Step 1: Declare the module
module TopModule(
    input clk,
    input reset,
    input j,
    input k,
    output reg out
);

// Step 2: Define the states
parameter OFF = 1'b0;
parameter ON = 1'b1;

// Step 3: Implement the state transition logic
reg state;
always @(posedge clk) begin
    // Step 5: Implement the reset logic
    if (reset) begin
        // Reset the state machine to OFF when reset = 1
        state <= OFF;
    end else begin
        // Step 3: Implement the state transition logic
        case (state)
            OFF: begin
                // If j = 1, transition to ON
                if (j) begin
                    state <= ON;
                end else begin
                    // Otherwise, remain in OFF
                    state <= OFF;
                end
            end
            ON: begin
                // If k = 1, transition to OFF
                if (k) begin
                    state <= OFF;
                end else begin
                    // Otherwise, remain in ON
                    state <= ON;
                end
            end
        endcase
    end
end

// Step 4: Implement the output logic
always @(*) begin
    // Step 4: Implement the output logic
    case (state)
        OFF: out = 1'b0; // Output 0 when in OFF state
        ON: out = 1'b1; // Output 1 when in ON state
    endcase
end

endmodule
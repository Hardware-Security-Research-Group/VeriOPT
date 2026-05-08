module TopModule (
    input clk,
    input reset,
    input j,
    input k,
    output reg out
);

// Step 1: Define parameters for states
parameter OFF = 1'b0;
parameter ON = 1'b1;

// Step 2: Declare state register
reg current_state;

// Step 4: State Transition Logic
always @(posedge clk) begin
    // Implement synchronous reset logic
    if (reset) begin
        current_state <= OFF; // Reset to OFF state
    end else begin
        // Implement state transition logic based on inputs j and k
        case (current_state)
            OFF: begin
                if (j) begin
                    current_state <= ON; // Transition to ON if j=1
                end else begin
                    current_state <= OFF; // Remain in OFF if j=0
                end
            end
            ON: begin
                if (k) begin
                    current_state <= OFF; // Transition to OFF if k=1
                end else begin
                    current_state <= ON; // Remain in ON if k=0
                end
            end
        endcase
    end
end

// Step 5: Output Logic
always @(*) begin
    // Update the output based on the current state
    case (current_state)
        OFF: out = 1'b0; // Set output to 0 when in OFF state
        ON:  out = 1'b1; // Set output to 1 when in ON state
    endcase
end

endmodule
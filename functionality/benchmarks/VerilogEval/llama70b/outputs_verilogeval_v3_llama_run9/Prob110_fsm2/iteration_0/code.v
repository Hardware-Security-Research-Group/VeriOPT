module TopModule(
    input  clk,
    input  areset,
    input  j,
    input  k,
    output reg out
);

// Step 1: Define the States and State Machine
parameter OFF = 1'b0; // OFF state
parameter ON = 1'b1;  // ON state

// Step 2: Implement the State Machine Logic
reg state; // current state

// Step 3: Implement the State Machine Transitions
always @(posedge clk or posedge areset) begin
    // Step 5: Handle Asynchronous Reset
    if(areset) begin
        state <= OFF; // Reset to OFF state
    end else begin
        // Step 3: Implement the State Machine Transitions
        case(state)
            OFF: begin
                if(j) begin
                    state <= ON; // Transition to ON state when j is 1
                end else begin
                    state <= OFF; // Stay in OFF state when j is 0
                end
            end
            ON: begin
                if(k) begin
                    state <= OFF; // Transition to OFF state when k is 1
                end else begin
                    state <= ON; // Stay in ON state when k is 0
                end
            end
        endcase
    end
end

// Step 4: Implement the Output Logic
always @(*) begin
    // Step 4: Implement the Output Logic
    case(state)
        OFF: out <= 1'b0; // Output 0 when in OFF state
        ON: out <= 1'b1; // Output 1 when in ON state
    endcase
end

endmodule
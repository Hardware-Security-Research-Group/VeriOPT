module TopModule (
    input clk,
    input areset,
    input j,
    input k,
    output reg out
);

// Parameters for defining states
parameter OFF = 1'b0;
parameter ON = 1'b1;

// Register to hold the current state
reg state;

// Register to determine the next state based on inputs
reg next_state;

// Step 2: State Register Logic
// Always block sensitive to positive edge of clk and asynchronous active-high areset
always @(posedge clk or posedge areset) begin
    if (areset)
        // If areset is active, set the state to OFF
        state <= OFF;
    else
        // Otherwise, update the state with next_state
        state <= next_state;
end

// Step 3: Next State Logic
// Always block to determine the next_state based on current state and inputs j and k
always @(*) begin
    case (state)
        OFF: begin
            // If the current state is OFF
            if (j) 
                // If j is 1, next_state transitions to ON
                next_state = ON;
            else 
                // If j is 0, next_state remains OFF
                next_state = OFF;
        end
        ON: begin
            // If the current state is ON
            if (k) 
                // If k is 1, next_state transitions to OFF
                next_state = OFF;
            else 
                // If k is 0, next_state remains ON
                next_state = ON;
        end
        default: next_state = OFF; // Default state (safety)
    endcase
end

// Step 4: Output Logic
// Assign the output out based on the current state
always @(*) begin
    if (state == ON)
        // If the state is ON, set out to 1
        out = 1'b1;
    else
        // If the state is OFF, set out to 0
        out = 1'b0;
end

endmodule
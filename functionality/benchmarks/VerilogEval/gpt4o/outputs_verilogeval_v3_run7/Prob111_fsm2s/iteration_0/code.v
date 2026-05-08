module TopModule(
    input clk,
    input reset,
    input j,
    input k,
    output reg out
);

// Step 2: State Declaration
// Define state parameters
parameter OFF = 1'b0;
parameter ON  = 1'b1;

// Step 3: State Register
reg state;
reg next_state;

// Step 4: Next State Logic
// Determine next state based on current state and inputs j, k
always @(*) begin
    case (state)
        OFF: begin
            if (j == 1'b1)
                next_state = ON; // Transition from OFF to ON on j=1
            else
                next_state = OFF; // Remain in OFF on j=0
        end
        ON: begin
            if (k == 1'b1)
                next_state = OFF; // Transition from ON to OFF on k=1
            else
                next_state = ON; // Remain in ON on k=0
        end
        default: 
            next_state = OFF; // Default state
    endcase
end

// Step 5: State Transition Logic
// Update current state on the positive edge of clk and synchronous reset
always @(posedge clk) begin
    if (reset)
        state <= OFF; // Set state to OFF on reset
    else
        state <= next_state; // Update state to next_state
end

// Step 6: Output Logic
// Set output based on the current state
always @(*) begin
    case (state)
        OFF: out = 1'b0; // Output is 0 in OFF state
        ON:  out = 1'b1; // Output is 1 in ON state
        default: out = 1'b0; // Default output
    endcase
end

endmodule
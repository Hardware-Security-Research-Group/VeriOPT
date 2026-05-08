module TopModule (
    input clk,        // Clock signal
    input areset,     // Asynchronous reset (active high)
    input j,          // Input signal j
    input k,          // Input signal k
    output reg out    // Output signal
);

// Step 2: Define State Parameters
parameter OFF = 1'b0;
parameter ON = 1'b1;

// Step 3: Declare State Register
reg state;

// Step 4: State Transition Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Step 4a: Reset condition - Set state to OFF
        state <= OFF;
    end else begin
        // Step 4b: State transition logic
        case (state)
            OFF: begin
                // Step 4b1: Transition from OFF to ON if j=1
                if (j) state <= ON;
                // OFF stays OFF if j=0 (implicit in state holding)
            end
            ON: begin
                // Step 4b2: Transition from ON to OFF if k=1
                if (k) state <= OFF;
                // ON stays ON if k=0 (implicit in state holding)
            end
        endcase
    end
end

// Step 5: Output Logic
always @(*) begin
    // Output is based solely on the current state
    case (state)
        OFF: out = 1'b0;  // Output 0 in OFF state
        ON:  out = 1'b1;  // Output 1 in ON state
    endcase
end

endmodule
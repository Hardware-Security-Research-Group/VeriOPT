module TopModule (
    input clk,
    input aresetn,
    input x,
    output reg z
);

// Step 1: Define the States
// Using 2 bits to represent the state
parameter S0 = 2'b00; // Initial state
parameter S1 = 2'b01; // State after detecting first '1'
parameter S2 = 2'b10; // State after detecting '10'

// Step 2: Declare state registers
reg [1:0] state, next_state;

// Step 3: State Transition Logic
// Always block sensitive to the positive edge of clk and negative edge of aresetn
always @(posedge clk or negedge aresetn) begin
    if (!aresetn)
        state <= S0; // On reset, set state to S0
    else
        state <= next_state; // Transition to the next state
end

// Step 4: Next State Logic and Output Logic
// Combinational logic to determine next state and output z
always @(*) begin
    case (state)
        S0: begin
            z = 0; // Default output for S0
            if (x)
                next_state = S1; // If x is '1', move to S1
            else
                next_state = S0; // Remain in S0
        end
        S1: begin
            z = 0; // Default output for S1
            if (!x)
                next_state = S2; // If x is '0', move to S2
            else
                next_state = S1; // Remain in S1
        end
        S2: begin
            if (x) begin
                z = 1; // Output '1' when back to S1 as '101' is detected
                next_state = S1; // Move to S1 to allow overlapping sequences
            end else begin
                z = 0; // Output '0' when not detecting '1'
                next_state = S0; // Move back to S0
            end
        end
        default: begin
            next_state = S0; // Default case
            z = 0; // Default output
        end
    endcase
end

endmodule
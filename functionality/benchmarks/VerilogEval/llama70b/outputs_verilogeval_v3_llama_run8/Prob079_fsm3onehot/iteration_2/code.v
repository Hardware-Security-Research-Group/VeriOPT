// Step 1: Define the module and ports
module TopModule(
    input clk, // Clock signal
    input in,
    input [3:0] state,
    output reg [3:0] next_state, // Fix: Changed next_state to reg type
    output reg out // Fix: Changed out to reg type
);

// Step 2: Determine the state transition logic
// Define the states using one-hot encoding
parameter A = 4'b0001;
parameter B = 4'b0010;
parameter C = 4'b0100;
parameter D = 4'b1000;

// Step 3: Implement the state transition logic
// Use a case statement to handle the different states and input conditions
always @(*) begin
    // Step 3a: Implement the next state logic for each state
    case (state)
        A: begin
            // If in = 0, next state is A; if in = 1, next state is B
            if (!in) next_state = A;
            else next_state = B;
        end
        B: begin
            // If in = 0, next state is C; if in = 1, next state is B
            if (!in) next_state = C;
            else next_state = B;
        end
        C: begin
            // If in = 0, next state is A; if in = 1, next state is D
            if (!in) next_state = A;
            else next_state = D;
        end
        D: begin
            // If in = 0, next state is C; if in = 1, next state is B
            if (!in) next_state = C;
            else next_state = B;
        end
        default: next_state = A; // Default to state A
    endcase
end

// Step 4: Determine the output logic
// Define the output logic equation for each state
// Step 5: Implement the output logic
// Use a case statement to handle the different states
always @(*) begin
    // Step 5a: Implement the output logic for each state
    case (state)
        A: out = 0; // Output is 0 for state A
        B: out = 0; // Output is 0 for state B
        C: out = 0; // Output is 0 for state C
        D: out = 1; // Output is 1 for state D
        default: out = 0; // Default output is 0
    endcase
end

// No need to synchronize next_state with the clock as it's already combinational
// No need to synchronize out with the clock as it's already combinational

endmodule
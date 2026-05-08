// Step 1: Define the states and transitions
// Define the states A and B as parameters
parameter A = 1'b0;
parameter B = 1'b1;

// Step 2: Declare the registers and wires
module TopModule (
    input clk,
    input areset,
    input in,
    output reg out
);

// Declare a register 'state' to store the current state of the machine
reg state;

// Step 3: Implement the state transition logic
// Use a case statement to determine the next state based on the current state and input signal 'in'
always @(posedge clk or negedge areset) begin
    // Step 5: Implement the asynchronous reset
    if (~areset) begin
        // Asynchronously reset the state to B if 'areset' is high
        state <= B;
    end else begin
        // For each state, check the input signal 'in' and transition to the next state accordingly
        case (state)
            A: if (!in) state <= B; else state <= A;
            B: if (!in) state <= A; else state <= B;
            default: state <= B;
        endcase
    end
end

// Step 4: Implement the output logic
// Use the current state to determine the output signal 'out'
always @(*) begin
    // Step 6: Assign the output signal
    case (state)
        A: out = 1'b0;
        B: out = 1'b1;
        default: out = 1'b1;
    endcase
end

endmodule
// Step 1: Define the states and transitions
// Define the states A and B as parameters
parameter A = 1'b0;
parameter B = 1'b1;

// Module TopModule with input and output ports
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
    // Fix: Set the state to B and output to 1 when reset is low
    if (~areset) begin
        state <= B; // Reset to state B
        // Fix: Add output logic inside the reset condition
        out <= B; // Reset output to 1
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
// Fix: Remove the separate always block for output logic
// Instead, use the output logic inside the state transition logic
// always @(*) begin
//     case (state)
//         A: out = 1'b0;
//         B: out = 1'b1;
//         default: out = 1'b1;
//     endcase
// end

// Combine the output logic with the state transition logic
// always @(posedge clk or negedge areset) begin
//     // ...
//     case (state)
//         A: out = 1'b0;
//         B: out = 1'b1;
//         default: out = 1'b1;
//     endcase
// end

// Fix: Instead of using a separate always block for output logic,
// use the output logic inside the state transition logic
// This way, the output is updated immediately when the state changes
always @(posedge clk or negedge areset) begin
    // Step 5: Implement the asynchronous reset
    if (~areset) begin
        state <= B; // Reset to state B
        out <= B; // Reset output to 1
    end else begin
        // For each state, check the input signal 'in' and transition to the next state accordingly
        case (state)
            A: begin
                if (!in) state <= B; else state <= A;
                out <= 1'b0; // Update output based on current state
            end
            B: begin
                if (!in) state <= A; else state <= B;
                out <= 1'b1; // Update output based on current state
            end
            default: begin
                state <= B;
                out <= 1'b1; // Update output based on current state
            end
        endcase
    end
end

endmodule
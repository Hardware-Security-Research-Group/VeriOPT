`timescale 1ns/1ns

// Step 1: Declare the Module and Ports
module TopModule(
    input clk,
    input reset,
    input in,
    output reg out
);

// Step 2: Define the States and State Transition Logic
// Define the states of the Moore state machine as parameters
parameter A = 2'd0;
parameter B = 2'd1;
parameter C = 2'd2;
parameter D = 2'd3;

// Declare a register to store the current state of the state machine
reg [1:0] current_state;

// Declare a register to store the next state of the state machine
reg [1:0] next_state;

// Step 3: Implement the Synchronous Reset
// Implement the synchronous active high reset that resets the FSM to state A
// Fix: Changed the reset condition to posedge clk to ensure synchronous reset
always @(posedge clk) begin
    if (reset) begin
        // Reset the current state to state A
        current_state <= A;
    end else begin
        // Update the current state with the next state
        current_state <= next_state;
    end
end

// Step 4: Implement the Output Logic
// Implement the output logic based on the current state of the state machine
always @(*) begin
    // Set the output to 0 for states A, B, and C
    // Set the output to 1 for state D
    case (current_state)
        A, B, C: out <= 0;
        D: out <= 1;
    endcase
end

// Step 5: Implement the State Transition Logic
// Implement the state transition logic based on the state transition table
// Fix: Combined the state transition logic and reset logic into a single always block
always @(posedge clk) begin
    if (reset) begin
        // Reset the next state to state A
        next_state <= A;
    end else begin
        // Update the next state based on the current state and input
        case (current_state)
            A: begin
                if (!in) begin
                    // If in is 0, stay in state A
                    next_state <= A;
                end else begin
                    // If in is 1, transition to state B
                    next_state <= B;
                end
            end
            B: begin
                if (!in) begin
                    // If in is 0, transition to state C
                    next_state <= C;
                end else begin
                    // If in is 1, stay in state B
                    next_state <= B;
                end
            end
            C: begin
                if (!in) begin
                    // If in is 0, transition to state A
                    next_state <= A;
                end else begin
                    // If in is 1, transition to state D
                    next_state <= D;
                end
            end
            D: begin
                if (!in) begin
                    // If in is 0, transition to state C
                    next_state <= C;
                end else begin
                    // If in is 1, transition to state B
                    next_state <= B;
                end
            end
        endcase
    end
end

// Initialization of current_state
initial current_state = A;

endmodule
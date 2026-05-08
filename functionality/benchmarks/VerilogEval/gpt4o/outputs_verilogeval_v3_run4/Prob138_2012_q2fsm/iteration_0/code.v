`timescale 1ns/1ns

// Module Declaration
module TopModule (
    input clk,          // Clock input
    input reset,        // Synchronous active-high reset
    input w,            // Input signal
    output reg z        // Output signal
);

// State Definitions: Assign unique binary codes to each state
parameter A = 3'b000, B = 3'b001, C = 3'b010, D = 3'b011, E = 3'b100, F = 3'b101;

// State Register Declaration: Holds the current state
reg [2:0] state, next_state;

// State Transition Logic (State Table)
// This block updates the current state on the positive edge of the clock or on reset
always @(posedge clk) begin
    if (reset)
        state <= A;     // On reset, go to state A
    else
        state <= next_state; // Update state to the next state
end

// Next State Logic: Determine the next state based on the current state and input w
always @(*) begin
    case (state)
        A: next_state = (w) ? B : A;  // Transition from A
        B: next_state = (w) ? C : D;  // Transition from B
        C: next_state = (w) ? E : D;  // Transition from C
        D: next_state = (w) ? F : A;  // Transition from D
        E: next_state = (w) ? E : D;  // Transition from E
        F: next_state = (w) ? C : D;  // Transition from F
        default: next_state = A;      // Default state is A
    endcase
end

// Output Logic: Determine the output z based on the current state
always @(*) begin
    case (state)
        E, F: z = 1;  // Output 1 in states E and F
        default: z = 0; // Output 0 in all other states
    endcase
end

endmodule
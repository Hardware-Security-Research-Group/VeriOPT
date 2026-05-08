// TopModule: A finite state machine with 6 states (A, B, C, D, E, F)
module TopModule(
    input clk,
    input reset,
    input w,
    output z
);

// Define the states of the FSM
parameter A = 2'b00, B = 2'b01, C = 2'b10, D = 2'b11, E = 3'b100, F = 3'b101;

// Current state and next state of the FSM
reg [2:0] current_state; // Current state of the FSM
reg [2:0] next_state; // Next state of the FSM

// Step 1: Implement the state flip-flops
// Fix: Changed the reset condition to posedge reset to match the active-high reset signal
always @(posedge clk or posedge reset) begin
    // If reset is high, reset the state to A
    if (reset) begin
        current_state <= A;
    end else begin
        // Update the current state with the next state
        current_state <= next_state;
    end
end

// Step 2: Implement the next state logic
always @(*) begin
    // Next state logic based on the current state and input
    case (current_state)
        A: next_state = (w == 1) ? B : A;
        B: next_state = (w == 1) ? C : D;
        C: next_state = (w == 1) ? E : D;
        D: next_state = (w == 1) ? F : A;
        E: next_state = (w == 1) ? E : D;
        F: next_state = (w == 1) ? C : D;
        default: next_state = A;
    endcase
end

// Step 3: Implement the output logic
// Fix: Changed the output logic to match the correct output for each state
assign z = (current_state == E || current_state == F) ? 1'b1 : 1'b0;

endmodule
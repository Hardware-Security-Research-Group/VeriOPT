// Step 1: Define the module interface
module TopModule(
    input  in,
    input  [1:0] state,
    output [1:0] next_state,
    output out
);

// Step 2: Determine the state transition logic
// Use a case statement to implement the state transition logic
always @(*) begin
    // Step 2a: Determine the next state based on the current state and input in
    case(state)
        2'b00: // State A
            if (~in) next_state = 2'b00; // Next state is A if in is 0
            else next_state = 2'b01; // Next state is B if in is 1
        2'b01: // State B
            if (~in) next_state = 2'b10; // Next state is C if in is 0
            else next_state = 2'b01; // Next state is B if in is 1
        2'b10: // State C
            if (~in) next_state = 2'b00; // Next state is A if in is 0
            else next_state = 2'b11; // Next state is D if in is 1
        2'b11: // State D
            if (~in) next_state = 2'b10; // Next state is C if in is 0
            else next_state = 2'b01; // Next state is B if in is 1
    endcase
end

// Step 3: Determine the output logic
// Use a case statement to implement the output logic
always @(*) begin
    // Step 3a: Determine the output based on the current state
    case(state)
        2'b00, 2'b01, 2'b10: // States A, B, C
            out = 1'b0; // Output is 0
        2'b11: // State D
            out = 1'b1; // Output is 1
    endcase
end

endmodule
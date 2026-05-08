// Step 1: Define the module interface
module TopModule(
    input  in,
    input  [3:0] state,
    output [3:0] next_state,
    output out
);

// Step 2: Determine the state transition logic
// Use the one-hot state encoding: A=4'b0001, B=4'b0010, C=4'b0100, D=4'b1000
// Derive the state transition logic equations by inspection:
// For state A: next_state = A if in = 0, next_state = B if in = 1
// For state B: next_state = C if in = 0, next_state = B if in = 1
// For state C: next_state = A if in = 0, next_state = D if in = 1
// For state D: next_state = C if in = 0, next_state = B if in = 1
// Implement the state transition logic using combinational logic
wire [3:0] next_state_A, next_state_B, next_state_C, next_state_D;
assign next_state_A = (in == 0) ? 4'b0001 : 4'b0010; // Step 2: Implement state A transition
assign next_state_B = (in == 0) ? 4'b0100 : 4'b0010; // Step 2: Implement state B transition
assign next_state_C = (in == 0) ? 4'b0001 : 4'b1000; // Step 2: Implement state C transition
assign next_state_D = (in == 0) ? 4'b0100 : 4'b0010; // Step 2: Implement state D transition

// Step 3: Determine the output logic
// Derive the output logic equations by inspection:
// For state A: out = 0
// For state B: out = 0
// For state C: out = 0
// For state D: out = 1
// Implement the output logic using combinational logic
// Step 4: Implement the combinational logic
// Use the state transition logic and output logic equations to implement the combinational logic
always @(*) begin
    case (state)
        4'b0001: begin // State A
            next_state = next_state_A; // Step 4: Assign next state for state A
            out = 0; // Step 4: Assign output for state A
        end
        4'b0010: begin // State B
            next_state = next_state_B; // Step 4: Assign next state for state B
            out = 0; // Step 4: Assign output for state B
        end
        4'b0100: begin // State C
            next_state = next_state_C; // Step 4: Assign next state for state C
            out = 0; // Step 4: Assign output for state C
        end
        4'b1000: begin // State D
            next_state = next_state_D; // Step 4: Assign next state for state D
            out = 1; // Step 4: Assign output for state D
        end
        default: begin
            next_state = 4'b0000; // Step 4: Assign default next state
            out = 0; // Step 4: Assign default output
        end
    endcase
end

endmodule
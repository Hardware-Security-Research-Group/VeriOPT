// Step 1: Define the module and its ports
module TopModule(
    input in,
    input [3:0] state,
    output [3:0] next_state,
    output out
);

// Step 2: Define the state encoding
// A=4'b0001, B=4'b0010, C=4'b0100, D=4'b1000

// Step 3: Derive the state transition logic
// For state A: next_state = A if in=0, next_state = B if in=1
// For state B: next_state = C if in=0, next_state = B if in=1
// For state C: next_state = A if in=0, next_state = D if in=1
// For state D: next_state = C if in=0, next_state = B if in=1
always @(*) begin
    // Step 3: Implement the state transition logic
    case(state)
        4'b0001: // State A
            if (~in) next_state = 4'b0001; // next_state = A if in=0
            else next_state = 4'b0010; // next_state = B if in=1
        4'b0010: // State B
            if (~in) next_state = 4'b0100; // next_state = C if in=0
            else next_state = 4'b0010; // next_state = B if in=1
        4'b0100: // State C
            if (~in) next_state = 4'b0001; // next_state = A if in=0
            else next_state = 4'b1000; // next_state = D if in=1
        4'b1000: // State D
            if (~in) next_state = 4'b0100; // next_state = C if in=0
            else next_state = 4'b0010; // next_state = B if in=1
        default: next_state = 4'b0001; // Default state
    endcase
end

// Step 4: Derive the output logic
// For state A: out = 0
// For state B: out = 0
// For state C: out = 0
// For state D: out = 1
always @(*) begin
    // Step 4: Implement the output logic
    case(state)
        4'b0001, // State A
        4'b0010, // State B
        4'b0100: // State C
            out = 1'b0; // out = 0
        4'b1000: // State D
            out = 1'b1; // out = 1
        default: out = 1'b0; // Default output
    endcase
end

endmodule
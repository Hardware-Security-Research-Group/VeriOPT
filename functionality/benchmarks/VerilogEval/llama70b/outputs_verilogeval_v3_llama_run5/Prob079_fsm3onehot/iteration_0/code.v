// Step 1: Define the module interface
module TopModule(
    input in,
    input [3:0] state,
    output [3:0] next_state,
    output out
);

// Step 2: Define the state encoding
parameter A = 4'b0001;
parameter B = 4'b0010;
parameter C = 4'b0100;
parameter D = 4'b1000;

// Step 3: Derive the state transition logic
// For state A:
// If in is 0, next state is A
// If in is 1, next state is B
// For state B:
// If in is 0, next state is C
// If in is 1, next state is B
// For state C:
// If in is 0, next state is A
// If in is 1, next state is D
// For state D:
// If in is 0, next state is C
// If in is 1, next state is B
always @(*) begin
    // Step 4: Derive the output logic
    // For states A, B, and C, output is 0
    // For state D, output is 1
    if (state == D) begin
        out = 1'b1;
    end else begin
        out = 1'b0;
    end
    
    // Step 5: Implement the combinational logic
    // Use the derived logic equations to implement the state transition and output logic
    case (state)
        A: begin
            if (in == 1'b0) begin
                next_state = A;
            end else begin
                next_state = B;
            end
        end
        B: begin
            if (in == 1'b0) begin
                next_state = C;
            end else begin
                next_state = B;
            end
        end
        C: begin
            if (in == 1'b0) begin
                next_state = A;
            end else begin
                next_state = D;
            end
        end
        D: begin
            if (in == 1'b0) begin
                next_state = C;
            end else begin
                next_state = B;
            end
        end
        default: next_state = A;
    endcase
end

// Step 6: Assign the next state and output values
// Already assigned in the always block above

endmodule
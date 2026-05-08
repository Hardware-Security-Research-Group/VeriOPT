module TopModule(
    input in,
    input [3:0] state,
    output reg [3:0] next_state,
    output reg out
);

// Parameters for state encoding
parameter A = 4'b0001;
parameter B = 4'b0010;
parameter C = 4'b0100;
parameter D = 4'b1000;

// Step 2: Implement the State Transition Logic
always @(*) begin
    case (state)
        // Substep 2a: If the current state is A
        A: begin
            if (in == 1'b0)
                next_state = A; // Next state is A
            else
                next_state = B; // Next state is B
        end

        // Substep 2b: If the current state is B
        B: begin
            if (in == 1'b0)
                next_state = C; // Next state is C
            else
                next_state = B; // Next state is B
        end

        // Substep 2c: If the current state is C
        C: begin
            if (in == 1'b0)
                next_state = A; // Next state is A
            else
                next_state = D; // Next state is D
        end

        // Substep 2d: If the current state is D
        D: begin
            if (in == 1'b0)
                next_state = C; // Next state is C
            else
                next_state = B; // Next state is B
        end

        // Default case to handle unexpected states
        default: begin
            next_state = A; // Default to state A
        end
    endcase
end

// Step 3: Implement the Output Logic
always @(*) begin
    // Substep 3a: If the current state is D, set out to 1
    if (state == D)
        out = 1;
    else
        out = 0; // Substep 3b: For all other states, set out to 0
end

endmodule
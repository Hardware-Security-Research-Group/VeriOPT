module TopModule (
    input [5:0] y,  // 6-bit input for state
    input w,        // 1-bit input for transitions
    output reg Y1,  // Output for state flip-flop y[1]
    output reg Y3   // Output for state flip-flop y[3]
);

    // Define state parameters using one-hot encoding
    localparam A = 6'b000001;  // State A
    localparam B = 6'b000010;  // State B
    localparam C = 6'b000100;  // State C
    localparam D = 6'b001000;  // State D
    localparam E = 6'b010000;  // State E
    localparam F = 6'b100000;  // State F

    reg [5:0] next_state;  // Register to hold the next state

    // State Transition Logic
    always @(*) begin
        case (y)
            A: begin
                // From state A, transition to B if w is 1, else remain in A
                if (w) next_state = B;
                else next_state = A;
            end
            B: begin
                // From state B, transition to C if w is 1, else to D
                if (w) next_state = C;
                else next_state = D;
            end
            C: begin
                // From state C, transition to E if w is 1, else to D
                if (w) next_state = E;
                else next_state = D;
            end
            D: begin
                // From state D, transition to F if w is 1, else to A
                if (w) next_state = F;
                else next_state = A;
            end
            E: begin
                // From state E, remain in E if w is 1, else to D
                if (w) next_state = E;
                else next_state = D;
            end
            F: begin
                // From state F, transition to C if w is 1, else to D
                if (w) next_state = C;
                else next_state = D;
            end
            default: begin
                // Handle unexpected input values by defaulting to state A
                next_state = A;  // Default state
            end
        endcase
    end

    // Output Logic
    always @(*) begin
        // Compute Y1 and Y3 based on the next state
        // Y1 is high when transitioning to state B
        Y1 = (next_state == B);
        // Y3 is high when transitioning to state D
        Y3 = (next_state == D);
    end

endmodule
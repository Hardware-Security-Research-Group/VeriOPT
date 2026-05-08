module TopModule (
    input [5:0] y,   // 6-bit input for current state
    input w,         // Input signal
    output reg Y1,   // Output corresponding to y[0]
    output reg Y2,   // Output corresponding to y[1]
    output reg Y3,   // Output corresponding to y[3]
    output reg Y4    // Output corresponding to y[3]
);

    // Step 2: Define State Encodings using one-hot encoding
    parameter A = 6'b000001;
    parameter B = 6'b000010;
    parameter C = 6'b000100;
    parameter D = 6'b001000;
    parameter E = 6'b010000;
    parameter F = 6'b100000;

    // Step 3: State Transition Logic for Y2 and Y4
    // Compute next state based on current state and input w
    always @(*) begin
        case (y)
            A: begin
                // Fix: Y2 is set when transitioning to state B
                Y2 = (w == 0); // Transition to B
                // Fix: Y4 is not active in transitions from state A
                Y4 = 0;
            end
            B: begin
                // Fix: Y2 is not active in transitions from state B
                Y2 = 0;
                // Fix: Y4 is set when transitioning to state C
                Y4 = (w == 0); // Transition to C
            end
            C: begin
                // Fix: Y2 is not active in transitions from state C
                Y2 = 0;
                // Fix: Y4 is set when transitioning to state E
                Y4 = (w == 0); // Transition to E
            end
            D: begin
                // Fix: Y2 is set when transitioning to state A
                Y2 = (w == 1); // Transition to A
                // Fix: Y4 is not active in transitions from state D
                Y4 = 0;
            end
            E: begin
                // Fix: Y2 is not active in transitions from state E
                Y2 = 0;
                // Fix: Y4 is not active in transitions from state E
                Y4 = 0; // Stay in E
            end
            F: begin
                // Fix: Y2 is not active in transitions from state F
                Y2 = 0;
                // Fix: Y4 is set when transitioning to state C
                Y4 = (w == 0); // Transition to C
            end
            default: begin
                // Fix: Default case to avoid latches
                Y2 = 0;
                Y4 = 0;
            end
        endcase
    end

    // Step 4: Output Logic for Y1 (state E and F have output 1)
    always @(*) begin
        // Y1 is high when in states E or F
        Y1 = (y == E) || (y == F);

        // Derive Y3 logic based on state transitions
        Y3 = (y == B && w == 0) || (y == C && w == 0) || (y == D && w == 1);
    end

endmodule
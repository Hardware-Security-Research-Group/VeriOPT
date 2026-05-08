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

    // Output Logic Derivation
    always @(*) begin
        // Derive Y1 and Y3 based on FSM state transitions
        case (y)
            A: begin
                Y1 = w;  // Transition to B if w = 1
                Y3 = 0;
            end
            B: begin
                Y1 = 0;
                Y3 = ~w;  // Transition to D if w = 0
            end
            C: begin
                Y1 = 0;
                Y3 = ~w;  // Transition to D if w = 0
            end
            D: begin
                Y1 = 0;
                Y3 = 0;  // Transition to A if w = 0
            end
            E: begin
                Y1 = 0;
                Y3 = ~w;  // Transition to D if w = 0
            end
            F: begin
                Y1 = 0;
                Y3 = ~w;  // Transition to D if w = 0
            end
            default: begin
                Y1 = 0;
                Y3 = 0;  // Default outputs for invalid states
            end
        endcase
    end

endmodule
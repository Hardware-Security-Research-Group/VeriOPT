module TopModule(
    input [5:0] y,   // Current state input (one-hot encoded)
    input w,         // Input signal indicating state transition condition
    output reg Y1,   // Output signal for state flip-flop y[1]
    output reg Y3    // Output signal for state flip-flop y[3]
);

    // Define Parameters for One-Hot Encoded State Representation
    parameter STATE_A = 6'b000001;
    parameter STATE_B = 6'b000010;
    parameter STATE_C = 6'b000100;
    parameter STATE_D = 6'b001000;
    parameter STATE_E = 6'b010000;
    parameter STATE_F = 6'b100000;

    // Declare Register for Next State
    reg [5:0] next_state;

    // State Transition Logic with Robustness
    always @(*) begin
        case (y)
            STATE_A: next_state = w ? STATE_B : STATE_A;
            STATE_B: next_state = w ? STATE_C : STATE_D;
            STATE_C: next_state = w ? STATE_E : STATE_D;
            STATE_D: next_state = w ? STATE_F : STATE_A;
            STATE_E: next_state = w ? STATE_E : STATE_D;
            STATE_F: next_state = w ? STATE_C : STATE_D;
            default: next_state = STATE_A; // Robust handling for invalid states
        endcase
    end

    // Output Logic for Y1 and Y3 with Robustness
    always @(*) begin
        // Ensure outputs are determined from `next_state` correctly
        Y1 = (next_state == STATE_B); // Output Y1 is true when next state is STATE_B
        Y3 = (next_state == STATE_D); // Output Y3 is true when next state is STATE_D
    end

endmodule
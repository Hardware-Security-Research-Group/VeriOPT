module TopModule(
    input [5:0] y,   // Current state input (one-hot encoded)
    input w,         // Input signal indicating state transition condition
    output reg Y1,   // Output signal for state flip-flop y[1]
    output reg Y3    // Output signal for state flip-flop y[3]
);

    // Step 1: Define Parameters for One-Hot Encoded State Representation
    parameter STATE_A = 6'b000001;
    parameter STATE_B = 6'b000010;
    parameter STATE_C = 6'b000100;
    parameter STATE_D = 6'b001000;
    parameter STATE_E = 6'b010000;
    parameter STATE_F = 6'b100000;

    // Step 2: Declare Register for Next State
    reg [5:0] next_state;

    // Step 3: State Transition Logic
    // Fix: Correct the state transition logic based on FSM rules
    always @(*) begin
        case (y)
            STATE_A: next_state = w ? STATE_B : STATE_A;
            STATE_B: next_state = w ? STATE_C : STATE_D;
            STATE_C: next_state = w ? STATE_E : STATE_D;
            STATE_D: next_state = w ? STATE_F : STATE_A;
            STATE_E: next_state = w ? STATE_E : STATE_D;
            STATE_F: next_state = w ? STATE_C : STATE_D;
            default: next_state = STATE_A; // Default to STATE_A for safety
        endcase
    end

    // Step 4: Output Logic for Y1 and Y3
    // Fix: Ensure outputs are determined from `next_state` correctly
    always @(*) begin
        // Y1 corresponds to the input of state flip-flop y[1], which is STATE_B
        Y1 = (next_state == STATE_B);

        // Y3 corresponds to the input of state flip-flop y[3], which is STATE_D
        Y3 = (next_state == STATE_D);
    end

endmodule
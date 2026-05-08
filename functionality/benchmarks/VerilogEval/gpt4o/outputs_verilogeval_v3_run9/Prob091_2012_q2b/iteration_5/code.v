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
    reg [5:0] current_state, next_state;

    // Validate if the input y is a valid one-hot encoded state
    wire valid_one_hot = (y == STATE_A) || (y == STATE_B) || (y == STATE_C) ||
                         (y == STATE_D) || (y == STATE_E) || (y == STATE_F);

    // State Transition Logic with Input Validation
    always @(*) begin
        if (valid_one_hot) begin
            case (y)
                STATE_A: next_state = w ? STATE_B : STATE_A;
                STATE_B: next_state = w ? STATE_C : STATE_D;
                STATE_C: next_state = w ? STATE_E : STATE_D;
                STATE_D: next_state = w ? STATE_F : STATE_A;
                STATE_E: next_state = w ? STATE_E : STATE_D;
                STATE_F: next_state = w ? STATE_C : STATE_D;
                default: next_state = STATE_A; // Default to STATE_A for invalid states
            endcase
        end else begin
            next_state = STATE_A; // Reset to a known safe state if y is invalid
        end
    end

    // State Update Logic: Update current_state at each clock cycle
    always @(posedge w) begin
        current_state <= next_state;
    end

    // Output Logic for Y1 and Y3
    always @(*) begin
        // Determine outputs based on current_state
        Y1 = (current_state == STATE_B); // Output Y1 is true when current state is STATE_B
        Y3 = (current_state == STATE_D); // Output Y3 is true when current state is STATE_D
    end

endmodule
module TopModule (
    input [5:0] y,  // State input using one-hot encoding
    input w,        // Input signal for state transition
    output reg Y1,  // Output signal for state flip-flop y[1]
    output reg Y3   // Output signal for state flip-flop y[3]
);

    // Define state constants using one-hot encoding
    parameter STATE_A = 6'b000001;
    parameter STATE_B = 6'b000010;
    parameter STATE_C = 6'b000100;
    parameter STATE_D = 6'b001000;
    parameter STATE_E = 6'b010000;
    parameter STATE_F = 6'b100000;

    // Declare a register to hold the current state
    reg [5:0] current_state;

    // Fix: Reset logic to initialize current_state to STATE_A
    initial begin
        current_state = STATE_A;
    end

    // Fix: State transition logic
    always @(*) begin
        // Check if the input y is a valid one-hot state
        if (y == STATE_A || y == STATE_B || y == STATE_C || y == STATE_D || y == STATE_E || y == STATE_F) begin
            current_state = y;  // Update current_state with valid input
        end else begin
            current_state = STATE_A;  // Default to STATE_A for invalid input
        end

        // State transitions based on current_state and input w
        case (current_state)
            STATE_A: current_state = (w == 1) ? STATE_B : STATE_A;
            STATE_B: current_state = (w == 1) ? STATE_C : STATE_D;
            STATE_C: current_state = (w == 1) ? STATE_E : STATE_D;
            STATE_D: current_state = (w == 1) ? STATE_F : STATE_A;
            STATE_E: current_state = (w == 1) ? STATE_E : STATE_D;
            STATE_F: current_state = (w == 1) ? STATE_C : STATE_D;
            default: current_state = STATE_A;  // Fix: Default to STATE_A for safety
        endcase
    end

    // Output logic
    always @(*) begin
        // Fix: Ensure Y1 logic is derived directly from FSM transitions
        Y1 = current_state[1];  // Direct assignment based on one-hot encoded state

        // Y3 logic already handling alternate valid condition
        Y3 = (current_state[3] & ~w) | (~y[3] & ~y[0] & ~w);
    end

endmodule
module TopModule (
    input [2:0] y,  // Current state input
    input w,        // Input signal
    output reg Y1   // Output signal
);

    // Parameters for state encoding
    parameter STATE_A = 3'b000;
    parameter STATE_B = 3'b001;
    parameter STATE_C = 3'b010;
    parameter STATE_D = 3'b011;
    parameter STATE_E = 3'b100;
    parameter STATE_F = 3'b101;

    // Registers for current and next state
    reg [2:0] state;
    reg [2:0] next_state;

    // Clock and reset logic to initialize and update state
    // FIX: Added clock and reset logic to ensure proper state initialization and updates
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            state <= STATE_A; // Initialize state to A
        else
            state <= next_state; // Update state based on next state logic
    end

    // State transition logic
    always @(*) begin
        case (state)
            STATE_A: begin
                if (w == 0)
                    next_state = STATE_B;
                else
                    next_state = STATE_A;
            end
            STATE_B: begin
                if (w == 0)
                    next_state = STATE_C;
                else
                    next_state = STATE_D;
            end
            STATE_C: begin
                if (w == 0)
                    next_state = STATE_E;
                else
                    next_state = STATE_D;
            end
            STATE_D: begin
                if (w == 0)
                    next_state = STATE_F;
                else
                    next_state = STATE_A;
            end
            STATE_E: begin
                if (w == 0)
                    next_state = STATE_E;
                else
                    next_state = STATE_D;
            end
            STATE_F: begin
                if (w == 0)
                    next_state = STATE_C;
                else
                    next_state = STATE_D;
            end
            default: next_state = STATE_A; // Default state
        endcase
    end

    // Output logic for Y1
    // FIX: Ensure Y1 reflects the correct state information
    always @(*) begin
        Y1 = state[1]; // Assign the middle bit of the state to Y1
    end

endmodule
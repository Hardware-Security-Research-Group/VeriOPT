module TopModule (
    input [2:0] y,  // Current state input
    input w,        // Input signal
    output Y1       // Output signal
);

    // Step 1: Declare necessary parameters for state encoding
    parameter STATE_A = 3'b000;
    parameter STATE_B = 3'b001;
    parameter STATE_C = 3'b010;
    parameter STATE_D = 3'b011;
    parameter STATE_E = 3'b100;
    parameter STATE_F = 3'b101;

    // Step 2: Declare registers for current and next state
    reg [2:0] state;
    reg [2:0] next_state;
    
    // Step 3: State transition logic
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

    // Step 4: Output logic
    assign Y1 = y[1]; // Assign y[1] to the output Y1

endmodule
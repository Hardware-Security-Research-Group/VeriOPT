module TopModule (
    input clk,          // Clock signal
    input reset_n,      // Active low reset signal
    input [2:0] y,      // Current state input
    input w,            // Input signal
    output reg Y1       // Output signal
);

    // Parameters for state encoding
    parameter STATE_A = 3'b000;
    parameter STATE_B = 3'b001;
    parameter STATE_C = 3'b010;
    parameter STATE_D = 3'b011;
    parameter STATE_E = 3'b100;
    parameter STATE_F = 3'b101;

    // Use `y` as the current state input for transitions
    reg [2:0] next_state;

    // FIX: State transition logic using `y` directly
    always @(*) begin
        case (y)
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

    // FIX: Output logic directly mapped to `y[1]`
    always @(*) begin
        Y1 = y[1]; // Output is directly mapped to the middle bit of the input state
    end

endmodule
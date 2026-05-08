module TopModule (
    input [2:0] y,  // 3-bit input (unused but required for testbench compatibility)
    input w,        // 1-bit input for state transitions
    input clk,      // Clock input for synchronous state transitions
    input rst_n,    // Active low reset
    output reg Y1   // 1-bit output
);

    // State encoding using parameters
    parameter STATE_A = 3'b000;
    parameter STATE_B = 3'b001;
    parameter STATE_C = 3'b010;
    parameter STATE_D = 3'b011;
    parameter STATE_E = 3'b100;
    parameter STATE_F = 3'b101;

    // Register to hold the current state
    reg [2:0] current_state;
    // Register to hold the next state
    reg [2:0] next_state;

    // State Transition Logic
    always @(*) begin
        case (current_state)
            // State A transitions
            STATE_A: begin
                if (w == 0)
                    next_state = STATE_B; // A (0) --0--> B
                else
                    next_state = STATE_A; // A (0) --1--> A
            end
            // State B transitions
            STATE_B: begin
                if (w == 0)
                    next_state = STATE_C; // B (0) --0--> C
                else
                    next_state = STATE_D; // B (0) --1--> D
            end
            // State C transitions
            STATE_C: begin
                if (w == 0)
                    next_state = STATE_E; // C (0) --0--> E
                else
                    next_state = STATE_D; // C (0) --1--> D
            end
            // State D transitions
            STATE_D: begin
                if (w == 0)
                    next_state = STATE_F; // D (0) --0--> F
                else
                    next_state = STATE_A; // D (0) --1--> A
            end
            // State E transitions
            STATE_E: begin
                if (w == 0)
                    next_state = STATE_E; // E (1) --0--> E
                else
                    next_state = STATE_D; // E (1) --1--> D
            end
            // State F transitions
            STATE_F: begin
                if (w == 0)
                    next_state = STATE_C; // F (1) --0--> C
                else
                    next_state = STATE_D; // F (1) --1--> D
            end
            // Default case for safety
            default: next_state = STATE_A;
        endcase
    end

    // State Update Logic with Clock and Reset
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            current_state <= STATE_A; // Reset to STATE_A
        else
            current_state <= next_state; // Update current state to next state
    end

    // Correct Output Logic
    always @(*) begin
        case (current_state)
            STATE_E, STATE_F: Y1 = 1; // States E and F have output Y1 = 1
            default: Y1 = 0;          // All other states have output Y1 = 0
        endcase
    end

endmodule
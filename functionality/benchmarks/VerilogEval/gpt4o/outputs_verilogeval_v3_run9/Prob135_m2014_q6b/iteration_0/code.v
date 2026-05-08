module TopModule (
    input [2:0] y,  // 3-bit input for current state
    input w,        // 1-bit input
    output Y1       // 1-bit output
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

    // Step 1: Declare the module TopModule with inputs y[2:0], w, and output Y1

    // Step 2: State Transition Logic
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

    // Step 3: State Update Logic
    always @(posedge w or negedge w) begin
        current_state <= next_state; // Update current state to next state
    end

    // Step 4: Output Logic
    assign Y1 = current_state[1]; // Output Y1 is the second bit of the current state

    // Step 5: Initialize States
    initial begin
        current_state = STATE_A; // Initialize current state to STATE_A
    end

endmodule
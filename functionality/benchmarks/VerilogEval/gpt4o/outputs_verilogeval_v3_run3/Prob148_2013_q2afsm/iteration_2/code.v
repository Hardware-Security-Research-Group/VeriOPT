module TopModule(
    input clk,
    input resetn,
    input [2:0] r,
    output reg [2:0] g
);

    // Step 1: State Encoding
    parameter STATE_A = 2'b00;
    parameter STATE_B = 2'b01;
    parameter STATE_C = 2'b10;
    parameter STATE_D = 2'b11;

    // Registers for current and next state
    reg [1:0] state, next_state;

    // Step 2: State Transition Logic
    // Always block for state transitions
    always @(posedge clk or negedge resetn) begin
        if (!resetn)
            state <= STATE_A; // Fix: Ensure reset initializes state correctly
        else
            state <= next_state; // Update state to next_state
    end

    // Step 3: Next State Logic
    // Always block for next state logic
    always @(*) begin
        case (state)
            STATE_A: begin
                // Fix: Ensure correct priority order for transitions from STATE_A
                if (r[0])
                    next_state = STATE_B; // Highest priority for r[0]
                else if (r[1])
                    next_state = STATE_C; // Next priority for r[1]
                else if (r[2])
                    next_state = STATE_D; // Lowest priority for r[2]
                else
                    next_state = STATE_A; // Remain in STATE_A if no requests
            end
            STATE_B: begin
                // Remain in STATE_B if r[0] is high
                if (r[0])
                    next_state = STATE_B;
                else
                    next_state = STATE_A;
            end
            STATE_C: begin
                // Remain in STATE_C if r[1] is high
                if (r[1])
                    next_state = STATE_C;
                else
                    next_state = STATE_A;
            end
            STATE_D: begin
                // Transition to STATE_A from STATE_D
                next_state = STATE_A;
            end
            default: next_state = STATE_A;
        endcase
    end

    // Step 4: Output Logic
    // Always block for output logic
    always @(posedge clk or negedge resetn) begin
        if (!resetn)
            g <= 3'b000; // Fix: Ensure outputs are reset
        else begin
            case (state)
                STATE_A: begin
                    // Outputs for STATE_A
                    g <= 3'b000;
                end
                STATE_B: begin
                    // Outputs for STATE_B
                    g <= 3'b001; // Ensure correct output in STATE_B
                end
                STATE_C: begin
                    // Outputs for STATE_C
                    g <= 3'b010; // Ensure correct output in STATE_C
                end
                STATE_D: begin
                    // Outputs for STATE_D
                    g <= 3'b100; // Ensure correct output in STATE_D
                end
                default: g <= 3'b000; // Default to all zeros if unknown state
            endcase
        end
    end

endmodule
module TopModule (
    input clk,
    input resetn,
    input x,
    input y,
    output reg f,
    output reg g
);

    // Parameters for state encoding
    parameter STATE_A = 3'b000;
    parameter STATE_F = 3'b001;
    parameter STATE_X_MONITOR = 3'b010;
    parameter STATE_G = 3'b011;
    parameter STATE_G_PERMANENT = 3'b100;
    parameter STATE_G_RESET = 3'b101;

    reg [2:0] current_state, next_state; // State registers
    reg [1:0] pattern_counter;           // Counter for x pattern 1, 0, 1
    reg [1:0] cycle_counter;             // Counter for monitoring y
    reg f_set;                           // Temporary flag for setting f

    // Initialize state and outputs
    initial begin
        current_state = STATE_A;
        f = 0;
        g = 0;
        pattern_counter = 0;
        cycle_counter = 0;
        f_set = 0;
    end

    // State transition logic
    always @(posedge clk) begin
        if (!resetn) begin
            // Reset all states and counters
            current_state <= STATE_A;
            pattern_counter <= 0;
            cycle_counter <= 0;
            f <= 0;
            g <= 0;
            f_set <= 0;
        end else begin
            // Transition to next state
            current_state <= next_state;
            
            // Fix: Monitor pattern 1, 0, 1 for x
            if (current_state == STATE_X_MONITOR) begin
                case (pattern_counter)
                    2'b00: if (x) pattern_counter <= 2'b01;
                    2'b01: if (!x) pattern_counter <= 2'b10;
                    2'b10: if (x) pattern_counter <= 2'b11;
                    default: pattern_counter <= 2'b00;
                endcase
            end

            // Fix: Monitor y within two cycles
            if (current_state == STATE_G) begin
                if (y) begin
                    cycle_counter <= 0;
                    next_state <= STATE_G_PERMANENT;
                end else if (cycle_counter < 2) begin
                    cycle_counter <= cycle_counter + 1;
                end else begin
                    next_state <= STATE_G_RESET;
                end
            end
        end
    end

    // Next state logic
    always @(*) begin
        next_state = current_state;
        case (current_state)
            STATE_A: begin
                // Transition from initial state A
                if (!resetn) next_state = STATE_A;
                else next_state = STATE_F;
                f_set = 0;
            end
            STATE_F: begin
                // Fix: Set f = 1 for one clock cycle
                if (!f_set) begin
                    f = 1;
                    f_set = 1;
                end else begin
                    f = 0;
                    next_state = STATE_X_MONITOR;
                end
            end
            STATE_X_MONITOR: begin
                // Reset f
                f = 0;
                // Check for pattern 1, 0, 1 in x
                if (pattern_counter == 2'b11) begin
                    next_state = STATE_G;
                    pattern_counter = 0; // Reset pattern counter
                end
            end
            STATE_G: begin
                g = 1;
                // Remain in STATE_G until y condition is met
            end
            STATE_G_PERMANENT: begin
                // Maintain g = 1 permanently
                g = 1;
            end
            STATE_G_RESET: begin
                // Reset g to 0 permanently
                g = 0;
            end
        endcase
    end

endmodule
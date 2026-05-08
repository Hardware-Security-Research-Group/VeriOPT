module TopModule (
    input clk,
    input resetn,
    input x,
    input y,
    output reg f,
    output reg g
);

    // State encoding
    typedef enum logic [2:0] {
        STATE_A = 3'b000,
        STATE_F = 3'b001,
        STATE_X_MONITOR = 3'b010,
        STATE_G_SET = 3'b011,
        STATE_Y_MONITOR = 3'b100
    } state_t;

    // Registers to hold the current and next state
    state_t current_state, next_state;

    // Register to hold the sequence of x inputs
    reg [2:0] x_sequence;

    // Counter for monitoring y input
    reg [1:0] y_counter;

    // Flag to indicate if g should be permanently set
    reg g_perm;

    // State transition logic
    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            // Reset logic: initialize all registers
            current_state <= STATE_A;
            x_sequence <= 3'b000;
            y_counter <= 2'b00;
            g_perm <= 1'b0;
        end else begin
            // Normal operation: update the current state
            current_state <= next_state;
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            STATE_A: begin
                // Wait for reset to be de-asserted
                next_state = STATE_F;
            end
            STATE_F: begin
                // Fix: Ensure f is set to 1 for one clock cycle
                next_state = STATE_X_MONITOR;
            end
            STATE_X_MONITOR: begin
                // Monitor x for the sequence 1, 0, 1
                if (x_sequence == 3'b101) begin
                    next_state = STATE_G_SET;
                end else begin
                    next_state = STATE_X_MONITOR;
                end
            end
            STATE_G_SET: begin
                // Set g to 1 and transition to monitoring y
                next_state = STATE_Y_MONITOR;
            end
            STATE_Y_MONITOR: begin
                // Monitor y for two clock cycles
                if (g_perm) begin
                    // Maintain g = 1 permanently
                    next_state = STATE_Y_MONITOR;
                end else if (y_counter == 2'b10) begin
                    // Fix: Correct y monitoring logic
                    next_state = STATE_Y_MONITOR;
                end else begin
                    next_state = STATE_Y_MONITOR;
                end
            end
            default: next_state = STATE_A;
        endcase
    end

    // Output logic
    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            f <= 1'b0;
            g <= 1'b0;
        end else begin
            // Default outputs
            f <= 1'b0;
            g <= g_perm;

            case (current_state)
                STATE_F: begin
                    f <= 1'b1; // Fix: Ensure f is set for one cycle
                end
                STATE_G_SET, STATE_Y_MONITOR: begin
                    g <= 1'b1;
                end
            endcase
        end
    end

    // Update x_sequence and y_counter
    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            x_sequence <= 3'b000;
            y_counter <= 2'b00;
            g_perm <= 1'b0;
        end else begin
            // Shift x input into x_sequence
            x_sequence <= {x_sequence[1:0], x};

            // Monitor y input
            if (current_state == STATE_Y_MONITOR) begin
                if (y) begin
                    g_perm <= 1'b1; // Fix: Set g_perm if y is 1
                end else if (y_counter < 2'b10) begin
                    y_counter <= y_counter + 1;
                end else begin
                    g_perm <= 1'b0;
                end
            end else begin
                y_counter <= 2'b00; // Reset counter outside STATE_Y_MONITOR
            end
        end
    end

endmodule
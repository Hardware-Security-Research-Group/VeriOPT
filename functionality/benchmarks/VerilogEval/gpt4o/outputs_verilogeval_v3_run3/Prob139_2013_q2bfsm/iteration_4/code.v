module TopModule (
    input clk,
    input resetn,
    input x,
    input y,
    output reg f,
    output reg g
);
    
    // State encoding
    parameter STATE_A = 2'b00;
    parameter STATE_F = 2'b01;
    parameter STATE_MONITOR_X = 2'b10;
    parameter STATE_G = 2'b11;
    
    // Registers for state and counters
    reg [1:0] state, next_state;
    reg [1:0] counter_x;
    reg [1:0] counter_y;
    reg g_permanent;  // Flag to maintain g status
    reg f_set;  // Flag to ensure f is set for only one cycle

    // Step 1: Initialize FSM to STATE_A on reset
    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            state <= STATE_A;
            counter_x <= 2'b00;
            counter_y <= 2'b00;
            f <= 1'b0;
            g <= 1'b0;
            g_permanent <= 1'b0;
            f_set <= 1'b0;
        end else begin
            state <= next_state;
        end
    end
    
    // Step 2-4: State transition logic
    always @(*) begin
        case (state)
            STATE_A: begin
                // Transition to STATE_F after reset is de-asserted
                next_state = STATE_F;
            end
            STATE_F: begin
                // Fix: Ensure f is set to 1 for only one clock cycle
                next_state = STATE_MONITOR_X;
            end
            STATE_MONITOR_X: begin
                // Improve: Robust monitoring of x for pattern 1, 0, 1
                if (x == 1'b1 && counter_x == 2'b00) begin
                    counter_x = 2'b01;
                    next_state = STATE_MONITOR_X;
                end else if (x == 1'b0 && counter_x == 2'b01) begin
                    counter_x = 2'b10;
                    next_state = STATE_MONITOR_X;
                end else if (x == 1'b1 && counter_x == 2'b10) begin
                    counter_x = 2'b00;
                    next_state = STATE_G;
                end else begin
                    counter_x = 2'b00;  // Reset counter if pattern is not matched
                    next_state = STATE_MONITOR_X;
                end
            end
            STATE_G: begin
                // Improve: Correctly handle y monitoring and g permanence
                if (counter_y < 2) begin
                    counter_y = counter_y + 1'b1;
                    if (y == 1'b1) begin
                        g_permanent = 1'b1;
                    end
                    next_state = STATE_G;
                end else begin
                    if (!g_permanent) begin
                        g = 1'b0;
                    end
                    next_state = STATE_G;
                end
            end
            default: next_state = STATE_A;
        endcase
    end
    
    // Step 5: Output logic
    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            f <= 1'b0;
            g <= 1'b0;
            f_set <= 1'b0;
        end else begin
            if (state == STATE_F && !f_set) begin
                f <= 1'b1;  // Fix: Set f for one clock cycle
                f_set <= 1'b1;  // Ensure f is only set once
            end else begin
                f <= 1'b0;
            end

            if (g_permanent) begin
                g <= 1'b1;  // Fix: Maintain g as 1 if g_permanent is set
            end else if (state != STATE_G) begin
                g <= 1'b0;  // Ensure g is reset if not in STATE_G and not permanent
            end
        end
    end

endmodule
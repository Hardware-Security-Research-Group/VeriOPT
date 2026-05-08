module TopModule (
    input clk,
    input resetn,
    input x,
    input y,
    output reg f,
    output reg g
);

    // Parameters for FSM states
    parameter STATE_A = 3'b000;
    parameter STATE_B = 3'b001;
    parameter STATE_C = 3'b010;
    parameter STATE_D = 3'b011;
    parameter STATE_E = 3'b100;
    parameter STATE_F = 3'b101;

    // Registers for FSM states
    reg [2:0] current_state, next_state;
    reg [2:0] x_sequence; // To track x input sequence
    reg [1:0] y_counter;  // To track clock cycles for y input
    reg triggered_f;      // Flag to ensure f is set for one cycle

    // State Transition Logic
    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            // Reset logic: stay in STATE_A
            current_state <= STATE_A;
            x_sequence <= 3'b000;
            y_counter <= 2'b00;
            triggered_f <= 0;
            f <= 0;
            g <= 0;
        end else begin
            current_state <= next_state;
            // Update x_sequence with new x input
            x_sequence <= {x_sequence[1:0], x};
            // Update y_counter if in STATE_D
            if (current_state == STATE_D) begin
                y_counter <= y_counter + 1;
            end else begin
                y_counter <= 0;
            end
            // Reset f after it has been set
            if (triggered_f) begin
                f <= 0;
                triggered_f <= 0;
            end
        end
    end

    // Calculate next state and output logic
    always @(*) begin
        // Default values
        next_state = current_state;
        f = 0;
        g = 0;

        case (current_state)
            STATE_A: begin
                if (resetn) begin
                    // Transition from STATE_A to STATE_B
                    next_state = STATE_B;
                    f = 1; // Fix: Ensure f is set to 1 only for one clock cycle
                    triggered_f = 1; // Set trigger to reset f in the next cycle
                end
            end

            STATE_B: begin
                if (x_sequence == 3'b101) begin
                    // Fix: Ensure proper detection of 101 sequence in x
                    next_state = STATE_C;
                end
            end

            STATE_C: begin
                // Set g to 1, transition to STATE_D
                g = 1;
                next_state = STATE_D;
            end

            STATE_D: begin
                if (y == 1) begin
                    // Fix: Transition to STATE_E if y is 1 within two cycles
                    next_state = STATE_E;
                end else if (y_counter == 2) begin
                    // Fix: Transition to STATE_F if y is not 1 within two cycles
                    next_state = STATE_F;
                end
                // Maintain g = 1 while in STATE_D
                g = 1;
            end

            STATE_E: begin
                // Maintain g = 1 permanently
                g = 1;
            end

            STATE_F: begin
                // Maintain g = 0 permanently
                g = 0;
            end

            default: begin
                next_state = STATE_A;
            end
        endcase
    end

endmodule
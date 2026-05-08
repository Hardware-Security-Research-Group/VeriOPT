module TopModule (
    input clk,
    input resetn,
    input x,
    input y,
    output reg f,
    output reg g
);

// Define FSM states
parameter STATE_A = 3'd0;
parameter STATE_B = 3'd1;
parameter STATE_C = 3'd2;
parameter STATE_D = 3'd3;
parameter STATE_E = 3'd4;

// Declare registers and wires
reg [2:0] state, next_state;
reg [1:0] x_sequence;
reg [1:0] y_counter;

// State transition logic
always @(posedge clk or negedge resetn) begin
    if (!resetn)
        state <= STATE_A; // Synchronous reset logic
    else
        state <= next_state; // Update state based on next_state
end

// Next state logic
always @(*) begin
    case (state)
        STATE_A: begin
            if (!resetn)
                next_state = STATE_A;
            else
                next_state = STATE_B; // Transition to STATE_B when resetn is de-asserted
        end

        STATE_B: begin
            next_state = STATE_C; // Transition to STATE_C after setting f to 1
        end

        STATE_C: begin
            // Fix: Reset x_sequence if 1,0,1 sequence is not forming
            if (x_sequence == 2'b10 && x == 1)
                next_state = STATE_D; // Detected sequence 1, 0, 1
            else begin
                x_sequence <= {x_sequence[0], x}; // Update sequence
                next_state = STATE_C;
            end
        end

        STATE_D: begin
            next_state = STATE_E; // Transition to STATE_E after setting g to 1
        end

        STATE_E: begin
            if (y == 1)
                g <= 1; // Keep g = 1 if y becomes 1
            else if (y_counter >= 2)
                next_state = STATE_A; // Reset to STATE_A if y does not become 1
            else
                next_state = STATE_E;
        end

        default: next_state = STATE_A;
    endcase
end

// State actions and output logic
always @(posedge clk or negedge resetn) begin
    if (!resetn) begin
        f <= 0;
        g <= 0;
        x_sequence <= 0;
        y_counter <= 0;
    end else begin
        case (state)
            STATE_A: begin
                // Ensure outputs are reset
                f <= 0;
                g <= 0;
                x_sequence <= 0;
                y_counter <= 0;
            end

            STATE_B: begin
                // Fix: Set f to 1 for one clock cycle
                f <= 1;
            end

            STATE_C: begin
                // Fix: Monitor x for the sequence 1, 0, 1
                x_sequence <= {x_sequence[0], x};
                f <= 0; // Ensure f is reset
            end

            STATE_D: begin
                // Fix: Set g to 1
                g <= 1;
                f <= 0; // Ensure f is reset
            end

            STATE_E: begin
                // Monitor y for two cycles
                if (y == 0)
                    y_counter <= y_counter + 1;
                else
                    y_counter <= 0;
                // Ensure g is maintained based on y
                if (y_counter < 2 && y == 1)
                    g <= 1;
                else if (y_counter >= 2)
                    g <= 0;
            end

            default: begin
                f <= 0;
                g <= 0;
            end
        endcase
    end
end

endmodule
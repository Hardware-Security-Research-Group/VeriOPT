module TopModule(
    input clk,
    input resetn,
    input x,
    input y,
    output reg f,
    output reg g
);

// Step 1: Define the module interface and parameters
parameter STATE_A = 2'd0;
parameter STATE_B = 2'd1;
parameter STATE_C = 2'd2;
parameter STATE_D = 2'd3;
parameter STATE_E = 2'd4;
parameter STATE_F = 2'd5;

// Step 2: Determine the states of the FSM
reg [1:0] state;
reg [1:0] next_state;

// Step 3: Define the state transitions
reg [1:0] x_seq; // Initialize x_seq here
reg [1:0] y_cnt; // Initialize y_cnt here

// Fix: Initialize x_seq and y_cnt to 0 in the reset condition
always @(posedge clk or negedge resetn) begin
    if (!resetn) begin
        state <= STATE_A;
        x_seq <= 0; // Reset x_seq
        y_cnt <= 0; // Reset y_cnt
        f <= 0;
        g <= 0;
    end else begin
        case (state)
            STATE_A: begin
                // Transition from State A to State B when reset is de-asserted
                next_state = STATE_B;
                f = 1;
                g = 0;
            end
            STATE_B: begin
                // Transition from State B to State C after one clock cycle
                next_state = STATE_C;
                f = 0;
                g = 0;
            end
            STATE_C: begin
                // Transition from State C to State D when x produces the sequence 1, 0, 1
                // Update x_seq here, instead of using another always block
                x_seq <= {x_seq[0], x};
                if (x_seq == 2'b101) begin
                    next_state = STATE_D;
                    f = 0;
                    g = 1;
                end else begin
                    next_state = STATE_C;
                    f = 0;
                    g = 0;
                end
            end
            STATE_D: begin
                // Transition from State D to State E when y is 1 within at most two clock cycles
                // Update y_cnt here, instead of using another always block
                if (y) begin
                    y_cnt = 0;
                end else if (y_cnt < 2) begin
                    y_cnt = y_cnt + 1;
                end
                if (y_cnt < 2 && y) begin
                    next_state = STATE_E;
                    f = 0;
                    g = 1;
                end else if (y_cnt == 2) begin
                    next_state = STATE_F;
                    f = 0;
                    g = 0;
                end else begin
                    next_state = STATE_D;
                    f = 0;
                    g = 1;
                end
            end
            STATE_E: begin
                // Maintain State E permanently (until reset)
                next_state = STATE_E;
                f = 0;
                g = 1;
            end
            STATE_F: begin
                // Maintain State F permanently (until reset)
                next_state = STATE_F;
                f = 0;
                g = 0;
            end
            default: begin
                // Fix for incomprehensible case expression
                next_state = STATE_A;
                f = 0;
                g = 0;
            end
        endcase
        state = next_state;
    end
end

// Fix: Update f and g based on the state
always @(posedge clk) begin
    case (state)
        STATE_A: begin
            f = 0;
            g = 0;
        end
        STATE_B: begin
            f = 1;
            g = 0;
        end
        STATE_C: begin
            f = 0;
            g = 0;
        end
        STATE_D: begin
            f = 0;
            g = 1;
        end
        STATE_E: begin
            f = 0;
            g = 1;
        end
        STATE_F: begin
            f = 0;
            g = 0;
        end
    endcase
end

endmodule
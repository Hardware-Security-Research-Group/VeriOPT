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

// Step 3: Define the state transitions
reg [1:0] next_state;

// Step 4: Implement the state machine logic
always @(posedge clk or negedge resetn) begin
    // Step 6: Add reset logic
    if (!resetn) begin
        state <= STATE_A;
        f <= 0;
        g <= 0;
    end else begin
        // Implement state transitions
        case (state)
            STATE_A: begin
                // Transition from State A to State B when reset is de-asserted
                if (resetn) begin
                    state <= STATE_B;
                    f <= 1;
                    g <= 0;
                end else begin
                    state <= STATE_A;
                    f <= 0;
                    g <= 0;
                end
            end
            STATE_B: begin
                // Transition from State B to State C after one clock cycle
                state <= STATE_C;
                f <= 0;
                g <= 0;
            end
            STATE_C: begin
                // Transition from State C to State D when x produces the sequence 1, 0, 1
                reg [1:0] x_seq;
                always @(posedge clk) begin
                    x_seq <= {x_seq[0], x};
                end
                if (x_seq == 2'b101) begin
                    state <= STATE_D;
                    f <= 0;
                    g <= 1;
                end else begin
                    state <= STATE_C;
                    f <= 0;
                    g <= 0;
                end
            end
            STATE_D: begin
                // Transition from State D to State E when y is 1 within at most two clock cycles
                reg [1:0] y_cnt;
                always @(posedge clk) begin
                    if (y) begin
                        y_cnt <= 0;
                    end else if (y_cnt < 2) begin
                        y_cnt <= y_cnt + 1;
                    end
                end
                if (y_cnt < 2 && y) begin
                    state <= STATE_E;
                    f <= 0;
                    g <= 1;
                end else if (y_cnt == 2) begin
                    state <= STATE_F;
                    f <= 0;
                    g <= 0;
                end else begin
                    state <= STATE_D;
                    f <= 0;
                    g <= 1;
                end
            end
            STATE_E: begin
                // Maintain State E permanently (until reset)
                state <= STATE_E;
                f <= 0;
                g <= 1;
            end
            STATE_F: begin
                // Maintain State F permanently (until reset)
                state <= STATE_F;
                f <= 0;
                g <= 0;
            end
        endcase
    end
end

endmodule
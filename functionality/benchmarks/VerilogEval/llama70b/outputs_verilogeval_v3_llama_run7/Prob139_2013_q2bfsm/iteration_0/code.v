module TopModule(
    input clk,
    input resetn,
    input x,
    input y,
    output reg f,
    output reg g
);

// Step 1: Define the Module Interface
// Module is already defined with the required input and output ports

// Step 2: Determine the Finite State Machine (FSM) States
parameter STATE_A = 2'd0; // Beginning state
parameter STATE_B = 2'd1; // Temporary state
parameter STATE_C = 2'd2; // Monitoring state for x input
parameter STATE_D = 2'd3; // Monitoring state for y input
parameter STATE_E = 2'd4; // Final state

reg [1:0] state; // Current state of the FSM

// Step 3: Implement the FSM State Transitions
always @(posedge clk or negedge resetn) begin
    if (!resetn) begin // Reset condition
        // Step 5: Implement the Reset Logic
        state <= STATE_A; // Reset the FSM to State A
        f <= 0; // Reset f to 0
        g <= 0; // Reset g to 0
    end else begin
        case (state)
            STATE_A: begin
                // Transition from State A to State B
                state <= STATE_B; // Transition to State B
                f <= 1; // Set f to 1 in State B
                g <= 0; // Reset g to 0
            end
            STATE_B: begin
                // Transition from State B to State C
                state <= STATE_C; // Transition to State C
                f <= 0; // Reset f to 0
                g <= 0; // Reset g to 0
            end
            STATE_C: begin
                // Monitor x input for sequence 1, 0, 1
                reg [1:0] x_counter; // Counter for x input sequence
                always @(posedge clk) begin
                    if (x_counter == 2'd2) begin // Sequence 1, 0, 1 detected
                        state <= STATE_D; // Transition to State D
                        g <= 1; // Set g to 1
                    end else if (x == 1 && x_counter == 2'd0) begin
                        x_counter <= x_counter + 1; // Increment counter
                    end else if (x == 0 && x_counter == 2'd1) begin
                        x_counter <= x_counter + 1; // Increment counter
                    end else if (x == 1 && x_counter == 2'd2) begin
                        x_counter <= x_counter + 1; // Increment counter
                    end
                end
            end
            STATE_D: begin
                // Monitor y input for value 1 within two clock cycles
                reg [1:0] y_counter; // Counter for y input
                always @(posedge clk) begin
                    if (y == 1) begin // y input is 1
                        state <= STATE_E; // Transition to State E
                        g <= 1; // Set g to 1 permanently
                    end else if (y_counter == 2'd1) begin // Two clock cycles passed without y = 1
                        state <= STATE_E; // Transition to State E
                        g <= 0; // Set g to 0 permanently
                    end else begin
                        y_counter <= y_counter + 1; // Increment counter
                    end
                end
            end
            STATE_E: begin
                // Final state, maintain g at its current value
                // No state transition
            end
        endcase
    end
end

endmodule
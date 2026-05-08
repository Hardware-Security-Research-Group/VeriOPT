module TopModule(
    input clk,
    input resetn,
    input x,
    input y,
    output reg f,
    output reg g
);

// Step 1: Define the module and its ports
// Already done in the module declaration above

// Step 2: Determine the finite state machine (FSM) states
parameter STATE_A = 4'd0; // Initial state
parameter STATE_B = 4'd1; // State where f is set to 1 for one clock cycle
parameter STATE_C = 4'd2; // State where FSM monitors x for sequence 1, 0, 1
parameter STATE_D = 4'd3; // State where g is set to 1 and FSM monitors y
parameter STATE_E = 4'd4; // State where g is maintained at 1 permanently
parameter STATE_F = 4'd5; // State where g is set to 0 permanently

reg [3:0] state; // Current state of the FSM
reg [3:0] next_state; // Next state of the FSM

// Step 3: Implement the state transition logic
// Fix: Corrected state transition logic to match the problem statement
always @(posedge clk or negedge resetn) begin
    // Step 6: Add reset logic
    if (!resetn) begin
        // Reset to initial state
        state <= STATE_A;
        next_state <= STATE_A;
    end else begin
        case (state)
            STATE_A: begin
                // Transition to State B when resetn is de-asserted
                if (~resetn) begin
                    next_state <= STATE_B;
                end else begin
                    next_state <= STATE_A;
                end
            end
            STATE_B: begin
                // Transition to State C after one clock cycle
                next_state <= STATE_C;
            end
            STATE_C: begin
                // Transition to State D when x produces sequence 1, 0, 1
                reg [2:0] x_count; // Count of x values
                always @(posedge clk) begin
                    if (x == 1'b1) begin
                        x_count <= x_count + 1'b1;
                    end else if (x == 1'b0) begin
                        x_count <= x_count;
                    end else begin
                        x_count <= 3'd0;
                    end
                end
                if (x_count == 3'd4) begin
                    next_state <= STATE_D;
                end else begin
                    next_state <= STATE_C;
                end
            end
            STATE_D: begin
                // Transition to State E or State F based on y
                reg [1:0] y_count; // Count of y values
                always @(posedge clk) begin
                    if (y == 1'b1) begin
                        y_count <= y_count + 1'b1;
                    end else if (y == 1'b0) begin
                        y_count <= y_count;
                    end else begin
                        y_count <= 2'd0;
                    end
                end
                if (y_count == 2'd1) begin
                    next_state <= STATE_E;
                end else if (y_count == 2'd2) begin
                    next_state <= STATE_F;
                end else begin
                    next_state <= STATE_D;
                end
            end
            STATE_E: begin
                // Maintain g at 1 permanently
                next_state <= STATE_E;
            end
            STATE_F: begin
                // Set g to 0 permanently
                next_state <= STATE_F;
            end
            default: begin
                next_state <= STATE_A;
            end
        endcase
        state <= next_state; // Update state
    end
end

// Step 4: Implement the output logic
// Fix: Corrected output logic to match the problem statement
always @(posedge clk or negedge resetn) begin
    // Step 6: Add reset logic
    if (!resetn) begin
        // Reset f and g to 0
        f <= 1'b0;
        g <= 1'b0;
    end else begin
        // Implement output logic
        case (state)
            STATE_B: begin
                // Set f to 1 for one clock cycle
                f <= 1'b1;
                g <= 1'b0;
            end
            STATE_C: begin
                f <= 1'b0;
                g <= 1'b0;
            end
            STATE_D: begin
                f <= 1'b0;
                g <= 1'b1;
            end
            STATE_E: begin
                // Maintain g at 1 permanently
                f <= 1'b0;
                g <= 1'b1;
            end
            STATE_F: begin
                // Set g to 0 permanently
                f <= 1'b0;
                g <= 1'b0;
            end
            default: begin
                f <= 1'b0;
                g <= 1'b0;
            end
        endcase
    end
end

// Step 5: Implement the sequential logic
reg [2:0] x_count; // Count of x values
reg [1:0] y_count; // Count of y values

// Fix: Added reset logic for x_count and y_count
always @(posedge clk or negedge resetn) begin
    if (!resetn) begin
        x_count <= 3'd0;
        y_count <= 2'd0;
    end else begin
        if (x == 1'b1) begin
            x_count <= x_count + 1'b1;
        end else if (x == 1'b0) begin
            x_count <= x_count;
        end else begin
            x_count <= 3'd0;
        end
        if (y == 1'b1) begin
            y_count <= y_count + 1'b1;
        end else if (y == 1'b0) begin
            y_count <= y_count;
        end else begin
            y_count <= 2'd0;
        end
    end
end

endmodule
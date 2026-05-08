module TopModule(
    input clk,
    input resetn,
    input x,
    input y,
    output reg f,
    output reg g
);

// State definitions
parameter STATE_A = 3'b000; // Initial state
parameter STATE_B = 3'b001; // Output f = 1
parameter STATE_C = 3'b010; // Monitor x for 1, 0, 1 sequence
parameter STATE_D = 3'b011; // Set g = 1 and monitor y
parameter STATE_E = 3'b100; // Maintain g = 1
parameter STATE_F = 3'b101; // Set g = 0

// Registers to hold the current state and x sequence
reg [2:0] current_state;
reg [2:0] x_sequence;
reg [1:0] y_counter;

// State Machine Implementation
always @(posedge clk or negedge resetn) begin
    // Synchronous Reset Logic
    if (!resetn) begin
        // Reset state and outputs
        current_state <= STATE_A;
        x_sequence <= 3'b000;
        y_counter <= 2'b00;
        f <= 0;
        g <= 0;
    end else begin
        case (current_state)
            // State A Logic: Initial state, wait for reset deassertion
            STATE_A: begin
                f <= 0;
                g <= 0;
                if (resetn) begin
                    // Transition to STATE_B after reset is deasserted
                    current_state <= STATE_B;
                end
            end
            
            // State B Logic: Output f = 1 for one clock cycle
            STATE_B: begin
                f <= 1; // Set f to 1
                current_state <= STATE_C; // Transition to STATE_C
            end
            
            // State C Logic: Monitor x for 1, 0, 1 sequence
            STATE_C: begin
                f <= 0; // Reset f to 0
                x_sequence <= {x_sequence[1:0], x}; // Shift x_sequence
                if (x_sequence == 3'b101) begin
                    // Detected pattern 1, 0, 1
                    current_state <= STATE_D; // Transition to STATE_D
                end
            end
            
            // State D Logic: Set g = 1 and monitor y
            STATE_D: begin
                g <= 1; // Set g to 1
                if (y == 1) begin
                    // y is 1, transition to maintaining g = 1
                    current_state <= STATE_E; // Transition to STATE_E
                end else begin
                    if (y_counter < 2) begin
                        y_counter <= y_counter + 1; // Increment y_counter
                    end else begin
                        // y != 1 within 2 cycles
                        current_state <= STATE_F; // Transition to STATE_F
                    end
                end
            end
            
            // State E Logic: Maintain g = 1 permanently
            STATE_E: begin
                g <= 1; // Keep g = 1
            end
            
            // State F Logic: Set g = 0 permanently
            STATE_F: begin
                g <= 0; // Keep g = 0
            end
            
            default: begin
                current_state <= STATE_A; // Default to STATE_A
            end
        endcase
    end
end

endmodule
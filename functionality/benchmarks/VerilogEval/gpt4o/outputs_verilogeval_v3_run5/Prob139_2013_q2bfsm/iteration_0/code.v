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
                if (resetn)
                    current_state <= STATE_B;
            end
            
            // State B Logic: Output f = 1 for one clock cycle
            STATE_B: begin
                f <= 1;
                current_state <= STATE_C;
            end
            
            // State C Logic: Monitor x for 1, 0, 1 sequence
            STATE_C: begin
                f <= 0;
                x_sequence <= {x_sequence[1:0], x};
                if (x_sequence == 3'b101)
                    current_state <= STATE_D;
            end
            
            // State D Logic: Set g = 1 and monitor y
            STATE_D: begin
                g <= 1;
                if (y == 1) begin
                    current_state <= STATE_E; // Transition to maintaining g = 1
                end else begin
                    if (y_counter < 2) begin
                        y_counter <= y_counter + 1;
                    end else begin
                        current_state <= STATE_F; // Transition to setting g = 0
                    end
                end
            end
            
            // State E Logic: Maintain g = 1 permanently
            STATE_E: begin
                g <= 1;
            end
            
            // State F Logic: Set g = 0 permanently
            STATE_F: begin
                g <= 0;
            end
            
            default: begin
                current_state <= STATE_A;
            end
        endcase
    end
end

endmodule
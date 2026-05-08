module TopModule(
    input clk,
    input resetn,
    input [2:0] r,
    output reg [2:0] g
);

// State definition using localparam
localparam STATE_A = 2'b00;
localparam STATE_B = 2'b01;
localparam STATE_C = 2'b10;
localparam STATE_D = 2'b11;

// Register to hold the current and next state
reg [1:0] current_state, next_state;

// Fix: Ensure synchronous reset in state flip-flops
always @(posedge clk) begin
    if (!resetn)
        current_state <= STATE_A; // Reset to STATE_A
    else
        current_state <= next_state; // Update to next state
end

// Fix: Correct state transition logic with improved priority handling
always @(*) begin
    case (current_state)
        STATE_A: begin
            // Fix: Handle all combinations with proper priority
            if (r[0])
                next_state = STATE_B; // Priority 1: Transition to STATE_B
            else if (r[1])
                next_state = STATE_C; // Priority 2: Transition to STATE_C
            else if (r[2])
                next_state = STATE_D; // Priority 3: Transition to STATE_D
            else
                next_state = STATE_A; // Remain in STATE_A
        end
        
        STATE_B: begin
            if (r[0])
                next_state = STATE_B; // Stay in STATE_B
            else
                next_state = STATE_A; // Transition to STATE_A
        end
        
        STATE_C: begin
            if (r[1])
                next_state = STATE_C; // Stay in STATE_C
            else
                next_state = STATE_A; // Transition to STATE_A
        end
        
        STATE_D: begin
            if (r[2])
                next_state = STATE_D; // Stay in STATE_D if r[2] is asserted
            else
                next_state = STATE_A; // Transition to STATE_A if r[2] is not asserted
        end
        
        default: begin
            next_state = STATE_A; // Default to STATE_A
        end
    endcase
end

// Fix: Correct output logic for each state
always @(*) begin
    g = 3'b000; // Default output
    case (current_state)
        STATE_B: g = 3'b001; // Output for STATE_B, set g[0]
        STATE_C: g = 3'b010; // Output for STATE_C, set g[1]
        STATE_D: g = 3'b100; // Output for STATE_D, set g[2]
        default: g = 3'b000; // Ensure default behavior
    endcase
end

endmodule
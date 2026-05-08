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

// Step 3: State Flip-Flops with synchronous reset
always @(posedge clk) begin
    if (!resetn)
        current_state <= STATE_A; // Reset to STATE_A
    else
        current_state <= next_state; // Update to next state
end

// Step 4: State Transition Logic
always @(*) begin
    case (current_state)
        STATE_A: begin
            if (r[0])
                next_state = STATE_B; // Transition to STATE_B
            else if (r[1])
                next_state = STATE_C; // Transition to STATE_C
            else if (r[2])
                next_state = STATE_D; // Transition to STATE_D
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
            next_state = STATE_A; // Transition to STATE_A
        end
        
        default: begin
            next_state = STATE_A; // Default to STATE_A
        end
    endcase
end

// Step 5: Output Logic
always @(*) begin
    g = 3'b000; // Default output
    case (current_state)
        STATE_B: g[0] = 1'b1; // Output for STATE_B
        STATE_C: g[1] = 1'b1; // Output for STATE_C
        // No output for STATE_D as per specification
        default: g = 3'b000;
    endcase
end

endmodule
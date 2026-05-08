module TopModule (
    input clk,
    input resetn,
    input [2:0] r,
    output reg [2:0] g
);

// Step 1: State Definition
localparam STATE_A = 2'b00;
localparam STATE_B = 2'b01;
localparam STATE_C = 2'b10;
localparam STATE_D = 2'b11;

// Step 2: Declare registers for current and next state
reg [1:0] current_state, next_state;

// Step 3: State Flip-Flops
// Update current state on positive edge of the clock and synchronous reset
always @(posedge clk) begin
    if (!resetn) begin
        current_state <= STATE_A; // Reset to STATE_A
    end else begin
        current_state <= next_state; // Move to the next state
    end
end

// Step 4: State Transition Logic (State Table)
// Determine the next state based on current state and input r
always @(*) begin
    case (current_state)
        STATE_A: begin
            if (r[0]) begin
                next_state = STATE_B; // Transition to STATE_B if r[0] is 1
            end else if (r[1]) begin
                next_state = STATE_C; // Transition to STATE_C if r[1] is 1
            end else if (r[2]) begin
                next_state = STATE_D; // Transition to STATE_D if r[2] is 1
            end else begin
                next_state = STATE_A; // Remain in STATE_A
            end
        end
        STATE_B: begin
            if (r[0]) begin
                next_state = STATE_B; // Remain in STATE_B if r[0] is 1
            end else begin
                next_state = STATE_A; // Transition back to STATE_A if r[0] is 0
            end
        end
        STATE_C: begin
            if (r[1]) begin
                next_state = STATE_C; // Remain in STATE_C if r[1] is 1
            end else begin
                next_state = STATE_A; // Transition back to STATE_A if r[1] is 0
            end
        end
        STATE_D: begin
            if (r[2]) begin
                next_state = STATE_D; // Remain in STATE_D if r[2] is 1
            end else begin
                next_state = STATE_A; // Transition back to STATE_A if r[2] is 0
            end
        end
        default: begin
            next_state = STATE_A; // Default to STATE_A
        end
    endcase
end

// Step 5: Output Logic
// Determine grant outputs based on current state
always @(*) begin
    case (current_state)
        STATE_B: g = 3'b001; // Grant device 0
        STATE_C: g = 3'b010; // Grant device 1
        STATE_D: g = 3'b100; // Grant device 2
        default: g = 3'b000; // No grant
    endcase
end

endmodule
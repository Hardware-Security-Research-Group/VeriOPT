module TopModule (
    input wire clk,
    input wire resetn,
    input wire [2:0] r,
    output reg [2:0] g
);

// Step 2: State Encoding
localparam STATE_A = 2'b00;
localparam STATE_B = 2'b01;
localparam STATE_C = 2'b10;
localparam STATE_D = 2'b11;

// Step 2: State Register
reg [1:0] current_state, next_state;

// Step 3: State Register Logic - Fix to make reset synchronous
always @(posedge clk) begin
    if (!resetn)
        current_state <= STATE_A; // Reset to STATE_A
    else
        current_state <= next_state; // Transition to next state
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
                next_state = STATE_B; // Remain in STATE_B
            else
                next_state = STATE_A; // Transition to STATE_A
        end
        STATE_C: begin
            if (r[1])
                next_state = STATE_C; // Remain in STATE_C
            else
                next_state = STATE_A; // Transition to STATE_A
        end
        STATE_D: begin
            if (r[2])
                next_state = STATE_D; // Remain in STATE_D
            else
                next_state = STATE_A; // Transition to STATE_A
        end
        default: begin
            next_state = STATE_A; // Default transition to STATE_A
        end
    endcase
end

// Step 5: Output Logic - Fix to include STATE_D
always @(*) begin
    g = 3'b000; // Default output
    case (current_state)
        STATE_B: g[0] = 1; // In STATE_B, set g[0] to 1
        STATE_C: g[1] = 1; // In STATE_C, set g[1] to 1
        STATE_D: g[2] = 1; // In STATE_D, set g[2] to 1
    endcase
end

endmodule
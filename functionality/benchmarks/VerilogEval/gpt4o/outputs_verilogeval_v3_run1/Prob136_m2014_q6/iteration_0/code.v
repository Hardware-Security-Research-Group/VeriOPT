module TopModule (
    input clk,
    input reset,
    input w,
    output reg z
);

// Step 1: State Encoding
parameter STATE_A = 3'b000, 
          STATE_B = 3'b001, 
          STATE_C = 3'b010, 
          STATE_D = 3'b011, 
          STATE_E = 3'b100, 
          STATE_F = 3'b101;

// Step 3: State Register
reg [2:0] current_state, next_state;

// Step 4: Sequential Logic
always @(posedge clk or posedge reset) begin
    if (reset) 
        current_state <= STATE_A; // On reset, go to state A
    else 
        current_state <= next_state; // Update state
end

// Step 5: Combinational Logic for State Transition
always @(*) begin
    case (current_state)
        STATE_A: begin
            if (w == 0)
                next_state = STATE_B;
            else
                next_state = STATE_A;
        end
        STATE_B: begin
            if (w == 0)
                next_state = STATE_C;
            else
                next_state = STATE_D;
        end
        STATE_C: begin
            if (w == 0)
                next_state = STATE_E;
            else
                next_state = STATE_D;
        end
        STATE_D: begin
            if (w == 0)
                next_state = STATE_F;
            else
                next_state = STATE_A;
        end
        STATE_E: begin
            if (w == 0)
                next_state = STATE_E;
            else
                next_state = STATE_D;
        end
        STATE_F: begin
            if (w == 0)
                next_state = STATE_C;
            else
                next_state = STATE_D;
        end
        default: 
            next_state = STATE_A; // Default case for safety
    endcase
end

// Step 6: Output Logic
always @(*) begin
    case (current_state)
        STATE_E, STATE_F: z = 1;
        default: z = 0;
    endcase
end

endmodule
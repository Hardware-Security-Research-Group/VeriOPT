module TopModule (
    input clk,
    input reset,
    input w,
    output reg z
);

// State Encoding
parameter STATE_A = 3'b000, 
          STATE_B = 3'b001, 
          STATE_C = 3'b010, 
          STATE_D = 3'b011, 
          STATE_E = 3'b100, 
          STATE_F = 3'b101;

// State Register
reg [2:0] current_state, next_state;

// Sequential Logic
always @(posedge clk or posedge reset) begin
    if (reset) 
        current_state <= STATE_A; // On reset, go to state A
    else 
        current_state <= next_state; // Update state
end

// Combinational Logic for State Transition
always @(*) begin
    case (current_state)
        STATE_A: begin
            if (w == 0)
                next_state = STATE_B; // Transition fix: A --0--> B
            else
                next_state = STATE_A; // Transition fix: A --1--> A
        end
        STATE_B: begin
            if (w == 0)
                next_state = STATE_C; // Transition fix: B --0--> C
            else
                next_state = STATE_D; // Transition fix: B --1--> D
        end
        STATE_C: begin
            if (w == 0)
                next_state = STATE_E; // Transition fix: C --0--> E
            else
                next_state = STATE_D; // Transition fix: C --1--> D
        end
        STATE_D: begin
            if (w == 0)
                next_state = STATE_F; // Transition fix: D --0--> F
            else
                next_state = STATE_A; // Transition fix: D --1--> A
        end
        STATE_E: begin
            if (w == 0)
                next_state = STATE_E; // Transition fix: E --0--> E
            else
                next_state = STATE_D; // Transition fix: E --1--> D
        end
        STATE_F: begin
            if (w == 0)
                next_state = STATE_C; // Transition fix: F --0--> C
            else
                next_state = STATE_D; // Transition fix: F --1--> D
        end
        default: 
            next_state = STATE_A; // Default case for safety
    endcase
end

// Output Logic
// Fix: Move output logic to be synchronized with the clock
always @(posedge clk or posedge reset) begin
    if (reset)
        z <= 0; // Ensure z is reset to 0
    else begin
        case (current_state)
            STATE_E, STATE_F: z <= 1; // Fix: z = 1 in states E and F
            default: z <= 0; // Fix: z = 0 in all other states
        endcase
    end
end

endmodule
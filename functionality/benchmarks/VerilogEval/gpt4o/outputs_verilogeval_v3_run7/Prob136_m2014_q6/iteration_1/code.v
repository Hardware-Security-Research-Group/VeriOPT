module TopModule (
    input clk,
    input reset,
    input w,
    output reg z
);
    // State Definitions
    parameter A = 3'b000; // State A
    parameter B = 3'b001; // State B
    parameter C = 3'b010; // State C
    parameter D = 3'b011; // State D
    parameter E = 3'b100; // State E
    parameter F = 3'b101; // State F
    
    reg [2:0] current_state, next_state;
    
    // Sequential Logic for State Transition
    always @(posedge clk or negedge reset) begin
        if (!reset) begin
            current_state <= A; // Reset to initial state A
        end else begin
            current_state <= next_state; // Update to next state
        end
    end
    
    // Combinational Logic for Next State
    always @(*) begin
        case (current_state)
            A: begin
                if (w == 0)
                    next_state = B; // Fix: Correct transition from A to B on w == 0
                else
                    next_state = A; // Fix: Correct transition from A to A on w == 1
            end
            B: begin
                if (w == 0)
                    next_state = C; // Fix: Correct transition from B to C on w == 0
                else
                    next_state = D; // Fix: Correct transition from B to D on w == 1
            end
            C: begin
                if (w == 0)
                    next_state = E; // Fix: Correct transition from C to E on w == 0
                else
                    next_state = D; // Fix: Correct transition from C to D on w == 1
            end
            D: begin
                if (w == 0)
                    next_state = F; // Fix: Correct transition from D to F on w == 0
                else
                    next_state = A; // Fix: Correct transition from D to A on w == 1
            end
            E: begin
                if (w == 0)
                    next_state = E; // Fix: Correct transition from E to E on w == 0
                else
                    next_state = D; // Fix: Correct transition from E to D on w == 1
            end
            F: begin
                if (w == 0)
                    next_state = C; // Fix: Correct transition from F to C on w == 0
                else
                    next_state = D; // Fix: Correct transition from F to D on w == 1
            end
            default: next_state = A; // Default state
        endcase
    end
    
    // Output Logic
    always @(*) begin
        case (current_state)
            E, F: z = 1; // Fix: Set z = 1 for states E and F
            default: z = 0; // Fix: Set z = 0 for all other states
        endcase
    end
endmodule
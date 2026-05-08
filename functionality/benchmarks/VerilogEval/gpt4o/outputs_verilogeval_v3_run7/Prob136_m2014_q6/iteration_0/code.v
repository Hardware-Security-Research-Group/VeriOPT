module TopModule (
    input clk,
    input reset,
    input w,
    output reg z
);
    // Step 2: State Definitions
    // Defining states using 3-bit encoding
    parameter A = 3'b000;
    parameter B = 3'b001;
    parameter C = 3'b010;
    parameter D = 3'b011;
    parameter E = 3'b100;
    parameter F = 3'b101;
    
    // Step 3: State Register Declaration
    reg [2:0] current_state, next_state;
    
    // Step 4: Sequential Logic for State Transition
    always @(posedge clk or negedge reset) begin
        if (!reset) begin
            current_state <= A; // Reset to initial state A
        end else begin
            current_state <= next_state; // Update to next state
        end
    end
    
    // Step 5: Combinational Logic for Next State
    always @(*) begin
        case (current_state)
            A: begin
                if (w == 0)
                    next_state = B;
                else
                    next_state = A;
            end
            B: begin
                if (w == 0)
                    next_state = C;
                else
                    next_state = D;
            end
            C: begin
                if (w == 0)
                    next_state = E;
                else
                    next_state = D;
            end
            D: begin
                if (w == 0)
                    next_state = F;
                else
                    next_state = A;
            end
            E: begin
                if (w == 0)
                    next_state = E;
                else
                    next_state = D;
            end
            F: begin
                if (w == 0)
                    next_state = C;
                else
                    next_state = D;
            end
            default: next_state = A; // Default state
        endcase
    end
    
    // Step 6: Output Logic
    always @(*) begin
        case (current_state)
            E, F: z = 1;
            default: z = 0;
        endcase
    end
endmodule
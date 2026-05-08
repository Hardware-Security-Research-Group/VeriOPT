module TopModule (
    input clk,
    input reset,
    input w,
    output reg z
);

    // Parameter definitions for state encoding
    parameter A = 3'b000, B = 3'b001, C = 3'b010, D = 3'b011, E = 3'b100, F = 3'b101;

    // Registers to hold the current and next state
    reg [2:0] current_state, next_state;

    // Fix: Ensure proper state transition logic and initialization
    always @(posedge clk or negedge reset) begin
        if (!reset) begin
            // On reset, set current_state to state A and output z to 0
            current_state <= A;
            z <= 0;
        end else begin
            // Update current_state to next_state at each positive clock edge
            current_state <= next_state;
        end
    end

    // Determine next state based on current state and input w
    always @(*) begin
        case (current_state)
            A: begin
                // A (0) --0--> B
                // A (0) --1--> A
                if (w == 0)
                    next_state = B;
                else
                    next_state = A;
            end
            B: begin
                // B (0) --0--> C
                // B (0) --1--> D
                if (w == 0)
                    next_state = C;
                else
                    next_state = D;
            end
            C: begin
                // C (0) --0--> E
                // C (0) --1--> D
                if (w == 0)
                    next_state = E;
                else
                    next_state = D;
            end
            D: begin
                // D (0) --0--> F
                // D (0) --1--> A
                if (w == 0)
                    next_state = F;
                else
                    next_state = A;
            end
            E: begin
                // E (1) --0--> E
                // E (1) --1--> D
                if (w == 0)
                    next_state = E;
                else
                    next_state = D;
            end
            F: begin
                // F (1) --0--> C
                // F (1) --1--> D
                if (w == 0)
                    next_state = C;
                else
                    next_state = D;
            end
            default: next_state = A; // Default case to handle undefined states
        endcase
    end

    // Fix: Ensure correct output logic based on the current state
    always @(posedge clk or negedge reset) begin
        if (!reset)
            z <= 0;
        else begin
            case (current_state)
                E: z <= 1; // E (1)
                F: z <= 1; // F (1)
                default: z <= 0; // All other states output 0
            endcase
        end
    end

endmodule
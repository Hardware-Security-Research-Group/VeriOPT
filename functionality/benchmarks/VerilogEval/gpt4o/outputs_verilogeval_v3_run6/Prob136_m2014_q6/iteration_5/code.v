module TopModule (
    input clk,
    input reset,
    input w,
    output reg z
);

    // Parameter definitions for state encoding
    parameter A = 3'b000, B = 3'b001, C = 3'b010, D = 3'b011, E = 3'b100, F = 3'b101;

    // Register to hold the current state
    reg [2:0] current_state;

    // Fix: Combine state transition and output logic for synchronization
    always @(posedge clk or negedge reset) begin
        if (!reset) begin
            // On reset, set current_state to state A and output z to 0
            current_state <= A;
            z <= 0;
        end else begin
            case (current_state)
                A: begin
                    // A (0) --0--> B
                    // A (0) --1--> A
                    if (w == 0)
                        current_state <= B;
                    else
                        current_state <= A;
                end
                B: begin
                    // B (0) --0--> C
                    // B (0) --1--> D
                    if (w == 0)
                        current_state <= C;
                    else
                        current_state <= D;
                end
                C: begin
                    // C (0) --0--> E
                    // C (0) --1--> D
                    if (w == 0)
                        current_state <= E;
                    else
                        current_state <= D;
                end
                D: begin
                    // D (0) --0--> F
                    // D (0) --1--> A
                    if (w == 0)
                        current_state <= F;
                    else
                        current_state <= A;
                end
                E: begin
                    // E (1) --0--> E
                    // E (1) --1--> D
                    if (w == 0)
                        current_state <= E;
                    else
                        current_state <= D;
                end
                F: begin
                    // F (1) --0--> C
                    // F (1) --1--> D
                    if (w == 0)
                        current_state <= C;
                    else
                        current_state <= D;
                end
                default: current_state <= A; // Default case to handle undefined states
            endcase

            // Update output z based on the current state
            case (current_state)
                E: z <= 1; // E (1)
                F: z <= 1; // F (1)
                default: z <= 0; // All other states output 0
            endcase
        end
    end

endmodule
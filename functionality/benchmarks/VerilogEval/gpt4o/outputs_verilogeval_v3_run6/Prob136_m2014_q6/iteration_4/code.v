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
                    z <= 0; // Output for A
                end
                B: begin
                    // B (0) --0--> C
                    // B (0) --1--> D
                    if (w == 0)
                        current_state <= C;
                    else
                        current_state <= D;
                    z <= 0; // Output for B
                end
                C: begin
                    // C (0) --0--> E
                    // C (0) --1--> D
                    if (w == 0)
                        current_state <= E;
                    else
                        current_state <= D;
                    z <= 0; // Output for C
                end
                D: begin
                    // D (0) --0--> F
                    // D (0) --1--> A
                    if (w == 0)
                        current_state <= F;
                    else
                        current_state <= A;
                    z <= 0; // Output for D
                end
                E: begin
                    // E (1) --0--> E
                    // E (1) --1--> D
                    if (w == 0)
                        current_state <= E;
                    else
                        current_state <= D;
                    z <= 1; // Output for E
                end
                F: begin
                    // F (1) --0--> C
                    // F (1) --1--> D
                    if (w == 0)
                        current_state <= C;
                    else
                        current_state <= D;
                    z <= 1; // Output for F
                end
                default: begin
                    current_state <= A; // Default case to handle undefined states
                    z <= 0; // Default output
                end
            endcase
        end
    end

endmodule
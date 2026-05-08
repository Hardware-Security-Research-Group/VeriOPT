module TopModule (
    input clk,
    input resetn,
    input [2:0] r,
    output reg [2:0] g
);

    // Step 1: Define Parameters for States
    parameter A = 2'b00;
    parameter B = 2'b01;
    parameter C = 2'b10;
    parameter D = 2'b11;

    // Step 2: Declare Registers for State
    reg [1:0] current_state, next_state;

    // Step 3: State Transition Logic (State Table)
    always @(*) begin
        case (current_state)
            A: begin
                if (r[0])
                    next_state = B; // Transition to B if r[0] is 1, highest priority
                else if (r[1])
                    next_state = C; // Transition to C if r[1] is 1 and r[0] is 0
                else if (r[2])
                    next_state = D; // Transition to D if r[2] is 1 and r[0], r[1] are 0
                else
                    next_state = A; // Remain in A if none of the above
            end

            B: begin
                if (r[0])
                    next_state = B; // Remain in B if r[0] is 1
                else
                    next_state = A; // Transition to A if r[0] is 0
            end

            C: begin
                if (r[1])
                    next_state = C; // Remain in C if r[1] is 1
                else
                    next_state = A; // Transition to A if r[1] is 0
            end

            D: begin
                next_state = A; // Transition to A (no grant associated with D)
            end

            default: next_state = A; // Default state
        endcase
    end

    // Step 4: State Flip-Flops with Synchronous Reset
    always @(posedge clk) begin
        if (!resetn)
            current_state <= A; // Reset to state A
        else
            current_state <= next_state; // Update state
    end

    // Step 5: Output Logic
    always @(*) begin
        // Default all grants to 0
        g = 3'b000;
        case (current_state)
            B: g[0] = 1; // Set g0 in state B
            C: g[1] = 1; // Set g1 in state C
            // No action needed for states A and D as defaults are already set
        endcase
    end

endmodule
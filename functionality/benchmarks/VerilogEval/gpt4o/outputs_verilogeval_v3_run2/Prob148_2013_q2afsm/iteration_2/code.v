module TopModule (
    input clk,
    input resetn,
    input [2:0] r,
    output reg [2:0] g
);

    // State Encoding
    parameter A = 2'b00, 
              B = 2'b01, 
              C = 2'b10, 
              D = 2'b11;

    // Registers for State
    reg [1:0] state, next_state;

    // State Transition Logic
    always @(posedge clk) begin
        if (!resetn)
            state <= A; // Synchronous reset to state A
        else
            state <= next_state; // Move to next state on clock edge
    end

    // Next State Logic
    always @(*) begin
        case (state)
            A: begin
                if (r[0]) 
                    next_state = B; // Transition to B if r[0] is set
                else if (r[1]) 
                    next_state = C; // Transition to C if r[1] is set
                else if (r[2]) 
                    next_state = D; // Transition to D if r[2] is set
                else 
                    next_state = A; // Remain in A if no requests
            end

            B: begin
                if (r[0]) 
                    next_state = B; // Stay in B if r[0] is still set
                else 
                    next_state = A; // Go back to A if r[0] is cleared
            end

            C: begin
                if (r[1]) 
                    next_state = C; // Stay in C if r[1] is still set
                else 
                    next_state = A; // Go back to A if r[1] is cleared
            end

            D: begin
                // Fix: Ensure state D logic is consistent
                if (r[2]) 
                    next_state = D; // Stay in D if r[2] is still set
                else
                    next_state = A; // Go back to A if r[2] is cleared
            end

            default: next_state = A; // Default to state A
        endcase
    end

    // Output Logic
    always @(*) begin
        case (state)
            B: g = 3'b001; // g[0] = 1 in state B
            C: g = 3'b010; // g[1] = 1 in state C
            D: g = 3'b100; // g[2] = 1 in state D
            default: g = 3'b000; // No grants in state A
        endcase
    end

endmodule
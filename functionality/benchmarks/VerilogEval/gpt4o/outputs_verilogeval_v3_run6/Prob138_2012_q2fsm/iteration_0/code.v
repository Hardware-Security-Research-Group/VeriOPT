module TopModule(
    input clk,
    input reset,
    input w,
    output reg z
);

    // Step 1: Define state parameters using 3-bit encoding
    parameter A = 3'b000, B = 3'b001, C = 3'b010, D = 3'b011, E = 3'b100, F = 3'b101;
    
    // Step 2: Define registers for current state and next state
    reg [2:0] current_state, next_state;

    // Step 3: Always block for state transition logic with synchronous reset
    always @(posedge clk) begin
        if (reset)
            current_state <= A; // Reset to state A
        else
            current_state <= next_state; // Update current state to next state
    end

    // Step 4: Always block for next state logic
    always @(*) begin
        case (current_state)
            A: begin
                if (w)
                    next_state = B;
                else
                    next_state = A;
            end
            B: begin
                if (w)
                    next_state = C;
                else
                    next_state = D;
            end
            C: begin
                if (w)
                    next_state = E;
                else
                    next_state = D;
            end
            D: begin
                if (w)
                    next_state = F;
                else
                    next_state = A;
            end
            E: begin
                if (w)
                    next_state = E;
                else
                    next_state = D;
            end
            F: begin
                if (w)
                    next_state = C;
                else
                    next_state = D;
            end
            default: next_state = A; // Default to state A
        endcase
    end

    // Step 5: Output logic for z
    always @(*) begin
        case (current_state)
            E, F: z = 1; // z is 1 in states E and F
            default: z = 0; // z is 0 in other states
        endcase
    end

endmodule
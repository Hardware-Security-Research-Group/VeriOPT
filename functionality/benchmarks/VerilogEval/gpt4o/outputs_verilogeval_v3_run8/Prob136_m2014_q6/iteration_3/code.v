module TopModule (
    input clk,
    input reset,
    input w,
    output reg z
);

    // Define state parameters for better readability
    parameter A = 3'b000;
    parameter B = 3'b001;
    parameter C = 3'b010;
    parameter D = 3'b011;
    parameter E = 3'b100;
    parameter F = 3'b101;

    // Declare state registers
    reg [2:0] state;      // Current state
    reg [2:0] next_state; // Next state

    // State register logic with immediate reset handling
    always @(posedge clk or negedge reset) begin
        if (!reset)
            state <= A;  // If reset is active, set state to A immediately
        else
            state <= next_state;  // Otherwise, update state to next_state
    end

    // Next state logic
    always @(*) begin
        case (state)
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
            default: next_state = A;  // Default state case
        endcase
    end

    // Output logic with explicit default assignment
    always @(*) begin
        z = 0;  // Default assignment to prevent unintended latches
        case (state)
            E: z = 1;  // z should be 1 in state E
            F: z = 1;  // z should be 1 in state F
            // No need for default here as default assignment is already done
        endcase
    end

endmodule
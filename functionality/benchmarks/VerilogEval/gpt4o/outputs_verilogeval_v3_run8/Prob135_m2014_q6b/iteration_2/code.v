module TopModule(
    input clk,          // Dedicated clock input
    input rst_n,        // Fix: Added reset input for initialization
    input [2:0] y,      // Provided as input, not used directly in this FSM
    input w,
    output Y1
);

    // State Register Declaration
    reg [2:0] current_state, next_state;

    // Output Logic
    assign Y1 = current_state[1];

    // Fix: Current State Logic with reset
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            current_state <= 3'b000; // Reset to state A
        else
            current_state <= next_state;
    end

    // Next-State Logic
    always @(*) begin
        case (current_state)
            3'b000: begin // State A
                if (w)
                    next_state = 3'b000; // Stay in A
                else
                    next_state = 3'b001; // Transition to B
            end

            3'b001: begin // State B
                if (w)
                    next_state = 3'b011; // Transition to D
                else
                    next_state = 3'b010; // Transition to C
            end

            3'b010: begin // State C
                if (w)
                    next_state = 3'b011; // Transition to D
                else
                    next_state = 3'b100; // Transition to E
            end

            3'b011: begin // State D
                if (w)
                    next_state = 3'b000; // Transition to A
                else
                    next_state = 3'b101; // Transition to F
            end

            3'b100: begin // State E
                if (w)
                    next_state = 3'b011; // Transition to D
                else
                    next_state = 3'b100; // Stay in E
            end

            3'b101: begin // State F
                if (w)
                    next_state = 3'b011; // Transition to D
                else
                    next_state = 3'b010; // Transition to C
            end

            default: begin
                next_state = 3'b000; // Default state A
            end
        endcase
    end

endmodule
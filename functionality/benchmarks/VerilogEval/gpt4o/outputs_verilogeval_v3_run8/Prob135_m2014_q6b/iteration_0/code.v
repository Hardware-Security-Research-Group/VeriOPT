module TopModule(
    input [2:0] y,
    input w,
    output Y1
);

    // Step 2: State Register Declaration
    reg [2:0] current_state, next_state;

    // Step 5: Output Logic
    assign Y1 = current_state[1];

    // Step 3: Current State Logic
    always @(posedge y[0]) begin
        current_state <= next_state;
    end

    // Step 4: Next-State Logic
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
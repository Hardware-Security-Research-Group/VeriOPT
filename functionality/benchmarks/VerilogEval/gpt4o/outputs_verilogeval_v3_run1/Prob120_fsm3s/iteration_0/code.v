module TopModule (
    input clk,
    input reset,
    input in,
    output out
);

    // Step 2: Declare the state parameters for the FSM
    parameter STATE_A = 2'b00;
    parameter STATE_B = 2'b01;
    parameter STATE_C = 2'b10;
    parameter STATE_D = 2'b11;

    // Step 3: Declare registers for the current state and next state
    reg [1:0] state, next_state;
    reg out_reg; // Output register

    // Step 4: Implement the state transition logic
    always @(posedge clk) begin
        if (reset) begin
            // Reset Logic: Set the current state to STATE_A
            state <= STATE_A;
        end else begin
            // Update the current state to next_state
            state <= next_state;
        end
    end

    // Step 5: Implement the next state logic
    always @(*) begin
        case (state)
            STATE_A: begin
                if (in == 1'b0)
                    next_state = STATE_A;
                else
                    next_state = STATE_B;
            end
            STATE_B: begin
                if (in == 1'b0)
                    next_state = STATE_C;
                else
                    next_state = STATE_B;
            end
            STATE_C: begin
                if (in == 1'b0)
                    next_state = STATE_A;
                else
                    next_state = STATE_D;
            end
            STATE_D: begin
                if (in == 1'b0)
                    next_state = STATE_C;
                else
                    next_state = STATE_B;
            end
            default: next_state = STATE_A; // Default to state A
        endcase
    end

    // Step 6: Implement the output logic
    always @(*) begin
        case (state)
            STATE_A, STATE_B, STATE_C: out_reg = 1'b0;
            STATE_D: out_reg = 1'b1;
            default: out_reg = 1'b0; // Default output
        endcase
    end

    // Step 7: Connect the output register to the output port
    assign out = out_reg;

endmodule
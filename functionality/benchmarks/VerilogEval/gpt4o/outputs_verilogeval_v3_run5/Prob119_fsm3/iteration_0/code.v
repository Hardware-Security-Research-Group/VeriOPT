module TopModule (
    input clk,
    input areset,
    input in,
    output reg out
);

    // Step 2: Define State Encoding using parameters
    parameter STATE_A = 2'b00;
    parameter STATE_B = 2'b01;
    parameter STATE_C = 2'b10;
    parameter STATE_D = 2'b11;

    // Step 3: State Register
    reg [1:0] current_state, next_state;

    // State transition on positive clock edge or asynchronous reset
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Reset the current state to STATE_A
            current_state <= STATE_A;
        end else begin
            // Transition to the next state
            current_state <= next_state;
        end
    end

    // Step 4: Next State Logic
    always @(*) begin
        case (current_state)
            STATE_A: begin
                if (in == 0)
                    next_state = STATE_A;
                else
                    next_state = STATE_B;
            end
            STATE_B: begin
                if (in == 0)
                    next_state = STATE_C;
                else
                    next_state = STATE_B;
            end
            STATE_C: begin
                if (in == 0)
                    next_state = STATE_A;
                else
                    next_state = STATE_D;
            end
            STATE_D: begin
                if (in == 0)
                    next_state = STATE_C;
                else
                    next_state = STATE_B;
            end
            default: begin
                next_state = STATE_A; // Default to STATE_A if undefined state
            end
        endcase
    end

    // Step 5: Output Logic
    always @(*) begin
        case (current_state)
            STATE_A, STATE_B, STATE_C: out = 0;
            STATE_D: out = 1;
            default: out = 0; // Default output
        endcase
    end

endmodule
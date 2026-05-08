module TopModule (
    input clk,
    input reset,
    input in,
    output reg out
);

    // Step 1: Define State Encoding
    parameter STATE_A = 2'b00;
    parameter STATE_B = 2'b01;
    parameter STATE_C = 2'b10;
    parameter STATE_D = 2'b11;

    // Step 2: Declare Registers for Current and Next State
    reg [1:0] current_state, next_state;

    // Step 3: State Transition Logic
    // Use an always block for synchronous state transitions
    always @(posedge clk) begin
        if (reset) begin
            // Synchronous reset to STATE_A
            current_state <= STATE_A;
        end else begin
            // Transition to next state
            current_state <= next_state;
        end
    end

    // Step 4: Next State Logic
    // Use a combinational always block to determine the next state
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
            default: next_state = STATE_A;
        endcase
    end

    // Step 5: Output Logic
    // Use a combinational always block to determine the output
    always @(*) begin
        case (current_state)
            STATE_D: out = 1; // Output 1 in STATE_D
            default: out = 0; // Output 0 in all other states
        endcase
    end

endmodule
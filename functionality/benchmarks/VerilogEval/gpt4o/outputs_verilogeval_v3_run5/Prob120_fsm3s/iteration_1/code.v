module TopModule (
    input clk,
    input reset,
    input in,
    output reg out
);

    // Parameter Declarations for State Encoding
    parameter STATE_A = 2'b00; // Represents state A
    parameter STATE_B = 2'b01; // Represents state B
    parameter STATE_C = 2'b10; // Represents state C
    parameter STATE_D = 2'b11; // Represents state D

    // Register Declarations for Current and Next State
    reg [1:0] current_state; // Holds the current state of the FSM
    reg [1:0] next_state;    // Holds the next state of the FSM

    // Step 2: State Register Logic - synchronous reset
    // Fix: Changed sensitivity to only posedge clk, handling reset inside the block
    always @(posedge clk) begin
        if (reset) begin
            // On reset, set current state to STATE_A
            current_state <= STATE_A;
        end else begin
            // Otherwise, update current state to next state
            current_state <= next_state;
        end
    end

    // Step 3: Next State Logic
    always @(*) begin
        case (current_state)
            STATE_A: begin
                // If in is 0, stay in STATE_A; if in is 1, go to STATE_B
                if (in == 1'b0) begin
                    next_state = STATE_A;
                end else begin
                    next_state = STATE_B;
                end
            end
            STATE_B: begin
                // If in is 0, go to STATE_C; if in is 1, stay in STATE_B
                if (in == 1'b0) begin
                    next_state = STATE_C;
                end else begin
                    next_state = STATE_B;
                end
            end
            STATE_C: begin
                // If in is 0, go to STATE_A; if in is 1, go to STATE_D
                if (in == 1'b0) begin
                    next_state = STATE_A;
                end else begin
                    next_state = STATE_D;
                end
            end
            STATE_D: begin
                // If in is 0, go to STATE_C; if in is 1, go to STATE_B
                if (in == 1'b0) begin
                    next_state = STATE_C;
                end else begin
                    next_state = STATE_B;
                end
            end
            default: begin
                // Default to STATE_A for safety
                next_state = STATE_A;
            end
        endcase
    end

    // Step 4: Output Logic
    always @(*) begin
        case (current_state)
            STATE_A: out = 1'b0; // Output 0 in STATE_A
            STATE_B: out = 1'b0; // Output 0 in STATE_B
            STATE_C: out = 1'b0; // Output 0 in STATE_C
            STATE_D: out = 1'b1; // Output 1 in STATE_D
            default: out = 1'b0; // Default to 0 for safety
        endcase
    end

endmodule
module TopModule(
    input clk,
    input resetn,
    input [2:0] r,
    output reg [2:0] g
);

    // Step 1: State Encoding
    parameter STATE_A = 2'b00;
    parameter STATE_B = 2'b01;
    parameter STATE_C = 2'b10;
    parameter STATE_D = 2'b11;

    // Registers for current and next state
    reg [1:0] state, next_state;

    // Step 2: State Transition Logic
    // Always block for state transitions
    always @(posedge clk) begin
        if (!resetn)
            state <= STATE_A; // Step 2a: Reset state to STATE_A
        else
            state <= next_state; // Step 2b: Update state to next_state
    end

    // Step 3: Next State Logic
    // Always block for next state logic
    always @(*) begin
        case (state)
            STATE_A: begin
                // Step 3a: Determine next state from STATE_A
                if (r[0])
                    next_state = STATE_B;
                else if (r[1])
                    next_state = STATE_C;
                else if (r[2])
                    next_state = STATE_D;
                else
                    next_state = STATE_A;
            end
            STATE_B: begin
                // Step 3b: Determine next state from STATE_B
                if (r[0])
                    next_state = STATE_B;
                else
                    next_state = STATE_A;
            end
            STATE_C: begin
                // Step 3c: Determine next state from STATE_C
                if (r[1])
                    next_state = STATE_C;
                else
                    next_state = STATE_A;
            end
            STATE_D: begin
                // Step 3d: Determine next state from STATE_D
                next_state = STATE_A;
            end
            default: next_state = STATE_A;
        endcase
    end

    // Step 4: Output Logic
    // Always block for output logic
    always @(*) begin
        case (state)
            STATE_A: begin
                // Step 4d: Outputs for STATE_A
                g = 3'b000;
            end
            STATE_B: begin
                // Step 4a: Outputs for STATE_B
                g = 3'b001;
            end
            STATE_C: begin
                // Step 4b: Outputs for STATE_C
                g = 3'b010;
            end
            STATE_D: begin
                // Step 4c: Outputs for STATE_D
                g = 3'b100;
            end
            default: g = 3'b000;
        endcase
    end

endmodule
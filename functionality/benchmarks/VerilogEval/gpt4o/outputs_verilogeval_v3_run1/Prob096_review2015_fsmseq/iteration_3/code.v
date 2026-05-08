module TopModule (
    input clk,
    input reset,
    input data,
    output reg start_shifting
);

    // State encoding using parameters
    parameter STATE_0 = 3'b000;  // Initial state
    parameter STATE_1 = 3'b001;  // Detected '1'
    parameter STATE_11 = 3'b010; // Detected '11'
    parameter STATE_110 = 3'b011; // Detected '110'
    parameter STATE_1101 = 3'b100; // Detected '1101'

    // Registers to hold the current and next state
    reg [2:0] current_state, next_state;

    // State Transition Logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Fix: Ensure synchronous reset
            current_state <= STATE_0;
            start_shifting <= 1'b0; // Ensure start_shifting is reset to 0
        end else begin
            // Update current state to the next state
            current_state <= next_state;
        end
    end

    // Next State Logic
    always @(*) begin
        case (current_state)
            STATE_0: begin
                if (data == 1'b1) 
                    next_state = STATE_1;
                else 
                    next_state = STATE_0;
            end

            STATE_1: begin
                if (data == 1'b1) 
                    next_state = STATE_11;
                else 
                    next_state = STATE_0;
            end

            STATE_11: begin
                if (data == 0) 
                    next_state = STATE_110;
                else 
                    next_state = STATE_11;
            end

            STATE_110: begin
                if (data == 1'b1) 
                    next_state = STATE_1101;
                else 
                    next_state = STATE_0;
            end

            STATE_1101: begin
                // Fix: Remain in STATE_1101 to ensure start_shifting stays high
                next_state = STATE_1101;
            end

            default: next_state = STATE_0; // Default case to handle undefined states
        endcase
    end

    // Output Logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Fix: Reset Logic for output
            start_shifting <= 1'b0; // Ensure start_shifting is reset to 0
        end else if (current_state == STATE_1101) begin
            // Fix: Set start_shifting to 1 when in STATE_1101 and maintain it
            start_shifting <= 1'b1;
        end
    end

endmodule
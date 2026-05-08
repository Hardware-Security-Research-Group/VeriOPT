module TopModule (
    input clk,
    input reset,
    input data,
    output reg start_shifting
);

    // State Definitions
    localparam STATE_0     = 3'b000; // Initial state, looking for the first '1'
    localparam STATE_1     = 3'b001; // Detected the first '1', looking for the second '1'
    localparam STATE_2     = 3'b010; // Detected '11', looking for '0'
    localparam STATE_3     = 3'b011; // Detected '110', looking for '1'
    localparam STATE_FOUND = 3'b100; // Sequence 1101 is found

    // Registers for current and next state
    reg [2:0] current_state, next_state;

    // Step 3: State Transition Logic with synchronous reset
    always @(posedge clk) begin
        if (reset) begin
            current_state <= STATE_0; // Reset state to STATE_0
            start_shifting <= 0; // Fix: Ensure start_shifting is reset
        end else begin
            current_state <= next_state; // Transition to next state
        end
    end

    // Step 4: Next State Logic
    always @(*) begin
        case (current_state)
            STATE_0: begin
                if (data) begin
                    next_state = STATE_1; // Transition to STATE_1 if data is 1
                end else begin
                    next_state = STATE_0; // Remain in STATE_0 if data is 0
                end
            end
            STATE_1: begin
                if (data) begin
                    next_state = STATE_2; // Transition to STATE_2 if data is 1
                end else begin
                    next_state = STATE_0; // Transition back to STATE_0 if data is 0
                end
            end
            STATE_2: begin
                if (!data) begin
                    next_state = STATE_3; // Transition to STATE_3 if data is 0
                end else begin
                    next_state = STATE_0; // Fix: Transition back to STATE_0 if data is 1
                end
            end
            STATE_3: begin
                if (data) begin
                    next_state = STATE_FOUND; // Transition to STATE_FOUND if data is 1
                end else begin
                    next_state = STATE_0; // Transition back to STATE_0 if data is 0
                end
            end
            STATE_FOUND: begin
                next_state = STATE_FOUND; // Remain in STATE_FOUND
            end
            default: begin
                next_state = STATE_0; // Default to STATE_0
            end
        endcase
    end

    // Step 5: Output Logic
    always @(posedge clk) begin
        if (reset) begin
            start_shifting <= 1'b0; // Reset output to 0
        end else if (current_state == STATE_FOUND) begin
            start_shifting <= 1'b1; // Set output to 1 when in STATE_FOUND
        end
    end

endmodule
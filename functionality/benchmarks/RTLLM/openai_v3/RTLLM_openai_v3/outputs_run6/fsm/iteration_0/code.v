`timescale 1ns/1ns

module fsm(
    input wire CLK,    // Clock signal
    input wire RST,    // Reset signal
    input wire IN,     // Input signal
    output reg MATCH   // Output signal indicating a match
);

    // Step 2: State Encoding
    // Define states using parameters
    parameter STATE_IDLE  = 3'b000;
    parameter STATE_1     = 3'b001;
    parameter STATE_10    = 3'b010;
    parameter STATE_100   = 3'b011;
    parameter STATE_1001  = 3'b100;
    parameter STATE_10011 = 3'b101;

    // Step 3: State Register
    reg [2:0] current_state, next_state;

    // Step 4: Sequential Logic
    always @(posedge CLK or posedge RST) begin
        if (RST) begin
            // On reset, set the current state to STATE_IDLE
            current_state <= STATE_IDLE;
        end else begin
            // Update the current state to the next state
            current_state <= next_state;
        end
    end

    // Step 5: Combinational Logic
    always @(*) begin
        // Default next state and MATCH
        next_state = current_state;
        MATCH = 1'b0;

        case (current_state)
            STATE_IDLE: begin
                if (IN == 1'b1) begin
                    next_state = STATE_1;
                end
            end
            STATE_1: begin
                if (IN == 1'b0) begin
                    next_state = STATE_10;
                end else begin
                    next_state = STATE_1; // Stay in current state if input is 1
                end
            end
            STATE_10: begin
                if (IN == 1'b0) begin
                    next_state = STATE_100;
                end else begin
                    next_state = STATE_1; // Reset to STATE_1 if input is 1
                end
            end
            STATE_100: begin
                if (IN == 1'b1) begin
                    next_state = STATE_1001;
                end else begin
                    next_state = STATE_IDLE; // Go to idle if input is 0
                end
            end
            STATE_1001: begin
                if (IN == 1'b1) begin
                    next_state = STATE_10011;
                    MATCH = 1'b1; // Set MATCH when the sequence 10011 is detected
                end else begin
                    next_state = STATE_10; // Go back to STATE_10 if input is 0
                end
            end
            STATE_10011: begin
                // Loop back to STATE_1 to detect overlapping sequences
                if (IN == 1'b1) begin
                    next_state = STATE_1;
                end else begin
                    next_state = STATE_10;
                end
                MATCH = 1'b0; // Reset MATCH after detection
            end
            default: begin
                next_state = STATE_IDLE;
            end
        endcase
    end

endmodule
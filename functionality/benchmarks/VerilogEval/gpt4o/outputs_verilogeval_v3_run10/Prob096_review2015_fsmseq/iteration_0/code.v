module TopModule (
    input clk,           // Clock signal
    input reset,         // Synchronous reset (active high)
    input data,          // Input data stream
    output reg start_shifting // Output signal to indicate sequence detected
);

    // Step 2: Define parameters for FSM states
    parameter IDLE = 3'b000,  // Initial state
              S1 = 3'b001,    // Detected first '1'
              S11 = 3'b010,   // Detected '11'
              S110 = 3'b011,  // Detected '110'
              FOUND = 3'b100; // Detected complete sequence '1101'

    // Step 3: Register Declaration
    reg [2:0] current_state, next_state; // FSM state registers

    // Step 4: Sequential Logic for State Transition
    always @(posedge clk) begin
        if (reset) begin
            // If reset is high, set the state to IDLE and clear start_shifting
            current_state <= IDLE;
            start_shifting <= 0;
        end else begin
            // Update current state to the next state
            current_state <= next_state;
        end
    end

    // Step 5 & 6: Combinational Logic for Next State and Output
    always @(*) begin
        // Default next state is the current state and start_shifting is 0
        next_state = current_state;
        start_shifting = 0;

        case (current_state)
            IDLE: begin
                if (data) begin
                    next_state = S1; // Detected first '1'
                end
            end

            S1: begin
                if (data) begin
                    next_state = S11; // Detected '11'
                end else begin
                    next_state = IDLE; // Return to IDLE if sequence is broken
                end
            end

            S11: begin
                if (!data) begin
                    next_state = S110; // Detected '110'
                end
            end

            S110: begin
                if (data) begin
                    next_state = FOUND; // Detected complete sequence '1101'
                end else begin
                    next_state = IDLE; // Return to IDLE if sequence is broken
                end
            end

            FOUND: begin
                // Stay in FOUND state and set start_shifting to 1
                start_shifting = 1;
            end

            default: begin
                next_state = IDLE; // Default state is IDLE
            end
        endcase
    end

endmodule
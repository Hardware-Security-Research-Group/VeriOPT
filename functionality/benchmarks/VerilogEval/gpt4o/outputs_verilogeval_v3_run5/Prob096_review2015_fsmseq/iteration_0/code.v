module TopModule (
    input clk,
    input reset,
    input data,
    output reg start_shifting
);

// State Encoding
parameter IDLE = 3'b000, 
          S1 = 3'b001, 
          S11 = 3'b010, 
          S110 = 3'b011, 
          FOUND = 3'b100;

// Registers to hold the current and next state
reg [2:0] current_state, next_state;

// Step 1: Define the Module and Ports
// Already done above with module declaration and port list

// Step 2: Define the State Encoding
// Parameters declared above for each state

// Step 3: Sequential Logic for State Transition
always @(posedge clk) begin
    if (reset) begin
        current_state <= IDLE; // Reset to initial state
        start_shifting <= 0;   // Reset output to 0
    end else begin
        current_state <= next_state; // Transition to next state
    end
end

// Step 4: Combinational Logic for Next State and Output
always @(*) begin
    case (current_state)
        IDLE: begin
            if (data)
                next_state = S1; // Detected 1, move to S1
            else
                next_state = IDLE; // Remain in IDLE
        end
        S1: begin
            if (data)
                next_state = S11; // Detected another 1, move to S11
            else
                next_state = IDLE; // Go back to IDLE
        end
        S11: begin
            if (~data)
                next_state = S110; // Detected 0, move to S110
            else
                next_state = S11; // Stay in S11
        end
        S110: begin
            if (data)
                next_state = FOUND; // Detected 1, sequence complete, move to FOUND
            else
                next_state = IDLE; // Go back to IDLE
        end
        FOUND: begin
            next_state = FOUND; // Remain in FOUND
        end
        default: begin
            next_state = IDLE; // Default to IDLE
        end
    endcase

    // Set the output based on the current state
    if (current_state == FOUND)
        start_shifting = 1; // Sequence found, set output
    else
        start_shifting = 0; // Sequence not found, reset output
end

// Step 5: Initialize the Registers
// Initialization handled within the reset condition in the sequential logic

endmodule
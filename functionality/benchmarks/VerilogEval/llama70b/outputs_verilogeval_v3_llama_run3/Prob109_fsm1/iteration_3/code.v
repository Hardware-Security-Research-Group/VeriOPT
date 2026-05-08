module TopModule(
    input  clk,
    input  areset,
    input  in,
    output reg out
);

// Step 1: Define the states of the Moore machine
parameter A = 1'b0, B = 1'b1;

// Step 2: Determine the state transitions
reg current_state;

// Step 3: Define the output signal
// This always block is used to define the output signal (out) based on the current state
always @(*) begin
    // Determine the output signal (out) based on the current state
    if (current_state == B) begin
        // In state B, out should be 1
        out <= 1'b1;
    end else if (current_state == A) begin
        // In state A, out should be 0
        out <= 1'b0;
    end
end

// Step 4: Implement the asynchronous reset and state transitions
// This always block is used to implement the asynchronous reset and state transitions
always @(posedge clk or areset) begin
    if (areset) begin
        // Asynchronous reset: set the state to B when the reset signal (areset) is high
        // FIX: Ensure that the reset logic is triggered as soon as the reset signal is high
        current_state <= B;
        // FIX: Reset output to 1 when in state B
        out <= 1'b1;
    end else begin
        // State transitions
        if (current_state == B) begin
            // From state B:
            if (in == 1'b0) begin
                // If input is 0, transition to state A
                current_state <= A;
            end else begin
                // If input is 1, stay in state B
                current_state <= B;
            end
        end else if (current_state == A) begin
            // From state A:
            if (in == 1'b0) begin
                // If input is 0, transition to state B
                current_state <= B;
            end else begin
                // If input is 1, stay in state A
                current_state <= A;
            end
        end
    end
end

// Initialize the state and output
// FIX: Initialize the state and output to ensure correct behavior
initial begin
    // Initialize the state to B
    current_state <= B;
    // Initialize the output to 1 (matching state B)
    out <= 1'b1;
end

endmodule
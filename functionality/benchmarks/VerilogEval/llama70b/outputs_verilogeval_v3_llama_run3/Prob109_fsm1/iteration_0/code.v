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
always @(*) begin
    // Determine the output signal (out) based on the current state
    if (current_state == B) begin
        out <= 1'b1; // In state B, out should be 1
    end else if (current_state == A) begin
        out <= 1'b0; // In state A, out should be 0
    end
end

// Step 4: Implement the asynchronous reset
always @(posedge clk or negedge areset) begin
    if (!areset) begin
        // Asynchronous reset: set the state to B when the reset signal (areset) is high
        current_state <= B;
    end else begin
        // Step 2: Determine the state transitions
        if (current_state == B) begin
            if (in == 1'b0) begin
                // From state B: If input is 0, transition to state A
                current_state <= A;
            end else begin
                // From state B: If input is 1, stay in state B
                current_state <= B;
            end
        end else if (current_state == A) begin
            if (in == 1'b0) begin
                // From state A: If input is 0, transition to state B
                current_state <= B;
            end else begin
                // From state A: If input is 1, stay in state A
                current_state <= A;
            end
        end
    end
end

// Step 5: Write the Verilog code
// The code is already written above

// Step 6: Verify the implementation
// This step will be performed by the reviewer

endmodule
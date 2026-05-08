// Step 1: Define the module name as TopModule with the specified interface
module TopModule(
    input  clk,
    input  reset,
    input  in,
    output reg out
);

// Step 2: Define the states of the Moore state machine
parameter B = 1'b0, A = 1'b1;

// Step 3: Define the signals
reg state, next_state;

// Step 4: Implement the state machine logic
// Fix: Changed the sensitivity list to only include posedge clk
// Fix: Moved the reset logic inside the posedge clk block
always @(posedge clk) begin
    // Fix: If reset is high, set state to B
    if (reset) begin
        state <= B;
    end else begin
        // Step 5: Update state based on the current state and input in
        state <= next_state;
    end
end

// Step 6: Implement the next state logic
always @(*) begin
    // Step 7: Use a case statement to handle the different states and inputs
    case (state)
        B: begin
            // Step 8: If state is B and in is 0, transition to state A
            if (!in) begin
                next_state <= A;
            end else begin
                // Step 9: If state is B and in is 1, stay in state B
                next_state <= B;
            end
        end
        A: begin
            // Step 10: If state is A and in is 0, transition to state B
            if (!in) begin
                next_state <= B;
            end else begin
                // Step 11: If state is A and in is 1, stay in state A
                next_state <= A;
            end
        end
    endcase
end

// Step 12: Implement the output logic
// Fix: Changed the sensitivity list to only include posedge clk
always @(posedge clk) begin
    // Step 13: If state is B, set out to 1
    if (state == B) begin
        out <= 1'b1;
    end else begin
        // Step 14: If state is A, set out to 0
        out <= 1'b0;
    end
end

endmodule
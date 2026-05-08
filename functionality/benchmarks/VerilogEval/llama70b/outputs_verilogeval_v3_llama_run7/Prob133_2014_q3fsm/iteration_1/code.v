module TopModule(
    input clk,
    input reset,
    input s,
    input w,
    output reg z
);

// Step 1: State Machine Logic
// a. Declare the states A and B
parameter A = 2'd0;
parameter B = 2'd1;
reg [1:0] state; // Declare the state register

// Step 1: State Machine Logic
// b. Implement the state transition from A to B when s = 1
// c. Implement the state B logic to examine the value of w in the next three clock cycles
reg transitioned; // Flag to indicate whether the state machine has transitioned from state A to state B
// Fix: Added a flag to ignore input 's' after transitioning from state A to state B
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Step 4: Reset Logic
        // a. Reset the state machine to state A when the reset signal is high
        state <= A;
        counter <= 2'd0;
        result <= 2'd0;
        z <= 1'd0;
        transitioned <= 1'd0; // Reset the transition flag
    end else begin
        case (state)
            A: begin
                // Implement the state transition from A to B when s = 1
                // Fix: Check the transition flag to ignore input 's' after transitioning from state A to state B
                if (s && !transitioned) begin
                    state <= B;
                    counter <= 2'd0;
                    result <= 2'd0;
                    transitioned <= 1'd1; // Set the transition flag
                end else begin
                    state <= A;
                end
            end
            B: begin
                // Implement the state B logic to examine the value of w in the next three clock cycles
                // Fix: Removed the check for input 's' in state B
                state <= B; // Stay in state B
            end
        endcase
    end
end

// Step 2: Counter Logic
// a. Declare a counter to keep track of the number of clock cycles in state B
reg [1:0] counter; // Declare the counter register

// Step 2: Counter Logic
// b. Increment the counter on each positive edge of the clock in state B
// c. Reset the counter when the FSM transitions back to state A or when the counter reaches 3
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Step 4: Reset Logic
        // b. Reset the counter when the reset signal is high
        counter <= 2'd0;
    end else if (state == B) begin
        if (counter == 2'd2) begin
            counter <= 2'd0; // Reset the counter when it reaches 3
        end else begin
            counter <= counter + 1'd1; // Increment the counter
        end
    end else begin
        counter <= 2'd0; // Reset the counter when state transitions back to A
    end
end

// Step 3: Output Logic
// a. Declare a variable to store the result of examining w
reg [1:0] result; // Declare the result register

// Step 3: Output Logic
// b. Update the result variable based on the value of w and the counter
// c. Set the output z to 1 if the result is 2, otherwise set it to 0
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Step 4: Reset Logic
        // b. Reset the result variable when the reset signal is high
        result <= 2'd0;
        z <= 1'd0;
    end else if (state == B) begin
        if (w) begin
            result <= result + 1'd1; // Increment the result when w = 1
        end
        if (counter == 2'd2) begin
            if (result == 2'd2) begin
                z <= 1'd1; // Set z to 1 if result is 2
            end else begin
                z <= 1'd0; // Set z to 0 otherwise
            end
            result <= 2'd0; // Reset the result
            // Fix: Removed the transition back to state A
        end
    end
end

endmodule
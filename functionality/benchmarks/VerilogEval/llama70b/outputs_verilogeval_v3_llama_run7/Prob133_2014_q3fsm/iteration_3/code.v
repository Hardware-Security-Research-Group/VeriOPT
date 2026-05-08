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
reg [1:0] counter; // Declare the counter register
reg [1:0] result; // Declare the result register
reg transitioned; // Flag to indicate whether the state machine has transitioned from state A to state B

// Fix: Added a flag to ignore input 's' after transitioning from state A to state B
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Step 4: Reset Logic
        // a. Reset the state machine to state A when the reset signal is high
        state <= A;
        counter <= 2'd0;
        result <= 2'd0;
        z <= 1'd0; // Reset the output 'z' when reset is high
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
                // Fix: Stay in state B and continue examining the input 'w'
                state <= B;
                if (counter == 2'd2) begin
                    if (result == 2'd2) begin
                        z <= 1'd1; // Set z to 1 if result is 2
                    end else begin
                        z <= 1'd0; // Set z to 0 otherwise
                    end
                    result <= 2'd0; // Reset the result
                    counter <= 2'd0; // Reset the counter
                end else begin
                    if (w) begin
                        result <= result + 1'd1; // Increment the result when w = 1
                    end
                    counter <= counter + 1'd1; // Increment the counter
                end
            end
        endcase
    end
end

// Fix: Reset the output 'z' when reset is high
always @(posedge reset) begin
    z <= 1'd0; // Reset the output 'z' when reset is high
end

endmodule
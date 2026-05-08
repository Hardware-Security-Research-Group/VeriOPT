module TopModule(
    input  clk,
    input  areset,
    input  x,
    output reg z
);

// Step 2: Define the states and their encoding
parameter A = 2'b01;
parameter B = 2'b10;

reg [1:0] current_state;

// Step 4: Implement the asynchronous reset logic
// Use an if statement to check for the asynchronous reset signal areset
// Fix: Changed the condition to check for high areset
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // If areset is high, reset the state to A
        // Fix: Reset the state to A when areset is high
        current_state <= A;
        z <= 0; // Fix: Initialize z to 0 when areset is high
    end else begin
        // Step 3: Implement the state machine logic
        // Fix: Modified the state machine logic to match the problem statement
        case (current_state)
            A: begin
                // If the current state is A
                if (x == 0) begin
                    // If x is 0, stay in state A
                    current_state <= A;
                    z <= 0;
                end else begin
                    // If x is 1, move to state B
                    current_state <= B;
                    z <= 1;
                end
            end
            B: begin
                // If the current state is B
                if (x == 0) begin
                    // If x is 0, stay in state B
                    current_state <= B;
                    z <= 1;
                end else begin
                    // If x is 1, stay in state B
                    current_state <= B;
                    z <= 0;
                end
            end
            default: begin
                // If the current state is unknown, stay in state A
                current_state <= A;
                z <= 0;
            end
        endcase
    end
end

endmodule
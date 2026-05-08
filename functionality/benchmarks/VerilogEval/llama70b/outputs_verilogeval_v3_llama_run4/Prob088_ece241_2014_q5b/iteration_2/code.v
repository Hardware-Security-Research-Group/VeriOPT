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
// Fix: Changed the condition to check for low areset
always @(posedge clk or negedge areset) begin
    if (!areset) begin
        // If areset is low, reset the state to A
        // Fix: Reset the state to A when areset is low
        current_state <= A;
    end else begin
        // Step 3: Implement the state machine logic
        case (current_state)
            A: begin
                // If the current state is A
                if (x == 0) begin
                    // If x is 0, stay in state A
                    current_state <= A;
                end else begin
                    // If x is 1, move to state B
                    current_state <= B;
                end
            end
            B: begin
                // If the current state is B
                if (x == 0) begin
                    // If x is 0, stay in state B
                    current_state <= B;
                end else begin
                    // If x is 1, stay in state B
                    current_state <= B;
                end
            end
            default: begin
                // If the current state is unknown, stay in state A
                current_state <= A;
            end
        endcase
    end
end

// Step 6: Assign the output z
// Use a continuous assignment statement to assign the output z
// Fix: Assign z based on the current state and input x
assign z = (current_state == B && x == 1) || (current_state == A && x == 1);

endmodule
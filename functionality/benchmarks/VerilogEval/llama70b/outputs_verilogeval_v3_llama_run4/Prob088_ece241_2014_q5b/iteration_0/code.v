module TopModule(
    input  clk,
    input  areset,
    input  x,
    output reg z
);

// Step 2: Define the states and their encoding
// Define the states A and B using one-hot encoding
parameter A = 2'b01;
parameter B = 2'b10;

// Step 1: Define the module and its ports
// Define the module name as TopModule
// Declare the input ports: clk, areset, x
// Declare the output port: z

// Step 5: Implement the sequential logic
// Use a reg to store the current state
reg [1:0] current_state;

// Step 3: Implement the state machine logic
// Use a case statement to determine the next state based on the current state and input x
// For each state, determine the output z based on the current state and input x
always @(posedge clk or posedge areset) begin
    // Step 4: Implement the asynchronous reset logic
    // Use an if statement to check for the asynchronous reset signal areset
    if (areset) begin
        // If areset is high, reset the state to A
        current_state <= A;
        z <= 0;
    end else begin
        // Step 3: Implement the state machine logic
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
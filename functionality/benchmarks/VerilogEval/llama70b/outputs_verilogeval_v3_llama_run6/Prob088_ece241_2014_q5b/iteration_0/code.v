// Step 1: Define the parameters and registers
module TopModule(
    input  clk,
    input  areset,
    input  x,
    output reg z
);

// Define the parameters for the states
parameter A = 2'b01;
parameter B = 2'b10;

// Declare the necessary registers to hold the current state and the next state
reg [1:0] current_state;
reg [1:0] next_state;

// Step 2: Determine the state encoding
// Use one-hot encoding to represent the states A and B
// Assign a unique binary code to each state (e.g., A = 2'b01, B = 2'b10)

// Step 3: Implement the state transition logic
// Write a case statement to handle the state transitions based on the current state and input x
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Step 5: Implement the reset logic
        // If areset is high, reset the current state to state A
        current_state <= A;
    end else begin
        // Step 6: Implement the sequential logic
        // Use a always block to update the current state register on the positive edge of the clock
        current_state <= next_state;
    end
end

// Step 4: Implement the output logic
// Use a case statement to generate the output z based on the current state and input x
always @(*) begin
    case (current_state)
        A: begin
            // For state A, check the value of x and generate the output z accordingly
            if (x == 0) begin
                z = 0;
                next_state = A;
            end else begin
                z = 1;
                next_state = B;
            end
        end
        B: begin
            // For state B, check the value of x and generate the output z accordingly
            if (x == 0) begin
                z = 1;
                next_state = B;
            end else begin
                z = 0;
                next_state = B;
            end
        end
        default: begin
            z = 0;
            next_state = A;
        end
    endcase
end

endmodule
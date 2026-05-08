module TopModule(
    input  clk,
    input  areset,
    input  train_valid,
    input  train_taken,
    output [1:0] state
);

// Step 1: Define the Module Interface
// Define the input and output ports as specified in the problem statement

// Step 2: Define the Counter Logic
// Define a two-bit register to store the counter value
reg [1:0] state_reg;

// Step 3: Implement Saturating Counter Logic
// Define the increment and decrement logic for the counter
always @(posedge clk or posedge areset) begin
    // Step 4: Implement Asynchronous Reset
    // Reset the counter to the weakly not-taken state (2'b01) when areset is asserted
    if (areset) begin
        state_reg <= 2'b01;
    end else begin
        // Step 2: Define the Counter Logic
        // Increment the counter when train_valid = 1 and train_taken = 1
        if (train_valid && train_taken) begin
            // Step 3: Implement Saturating Counter Logic
            // Check if the counter value is already at the maximum value (3) and do not increment further
            if (state_reg < 2'b11) begin
                state_reg <= state_reg + 1'b1;
            end
        // Decrement the counter when train_valid = 1 and train_taken = 0
        end else if (train_valid && !train_taken) begin
            // Step 3: Implement Saturating Counter Logic
            // Check if the counter value is already at the minimum value (0) and do not decrement further
            if (state_reg > 2'b00) begin
                state_reg <= state_reg - 1'b1;
            end
        // Keep the counter value unchanged when train_valid = 0
        end else begin
            state_reg <= state_reg;
        end
    end
end

// Step 5: Implement Sequential Logic
// Use a positive edge-triggered clock to trigger the sequential logic
// Assign the output state to the counter value
assign state = state_reg;

endmodule
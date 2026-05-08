module TopModule (
    input  clk,
    input  areset,
    input  train_valid,
    input  train_taken,
    output reg [1:0] state
);

// Step 1: Declare the module and its ports
// The module TopModule is declared with the specified ports: clk, areset, train_valid, train_taken, and state (2 bits).

// Step 2: Initialize the counter and define its behavior
// Initialize the counter to 2'b01 (weakly not-taken) when areset is asserted.
reg [1:0] counter; // counter value

// Step 3: Implement the counter logic
// Use an always block to update the counter value based on the train_valid and train_taken signals.
always @(posedge clk or posedge areset) begin
    // Step 4: Implement the reset logic
    // Reset the counter to 2'b01 when areset is asserted.
    if (areset) begin
        counter <= 2'b01; // Initialize the counter to 2'b01 (weakly not-taken) when areset is asserted
    end else begin
        // Step 3 (continued): Implement the counter logic
        if (train_valid) begin
            // Increment the counter (up to a maximum of 3) when train_valid = 1 and train_taken = 1
            if (train_taken) begin
                if (counter < 3) begin
                    counter <= counter + 1; // Increment the counter
                end
            end else begin
                // Decrement the counter (down to a minimum of 0) when train_valid = 1 and train_taken = 0
                if (counter > 0) begin
                    counter <= counter - 1; // Decrement the counter
                end
            end
        end
    end
end

// Step 5: Assign the counter value to the output port
// Assign the counter value to the output port state (2 bits).
always @(*) begin
    state = counter; // Assign the counter value to the output port state
end

endmodule
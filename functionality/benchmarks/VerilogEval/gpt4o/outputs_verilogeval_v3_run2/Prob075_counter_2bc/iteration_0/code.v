module TopModule (
    input clk,
    input areset,
    input train_valid,
    input train_taken,
    output reg [1:0] state
);

// Step 1: Declare a 2-bit register for the counter
reg [1:0] counter;

// Step 2: Asynchronous Reset Logic
// Implement asynchronous reset to set counter to weakly not-taken (2'b01)
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Condition 1: Reset the counter to 2'b01 when areset is active
        counter <= 2'b01;
    end else if (train_valid) begin
        // Step 3: Counter Update Logic
        if (train_taken) begin
            // Sub-Condition 2a: Increment counter when train_taken is high
            // Ensure counter does not exceed 3
            if (counter < 2'b11) begin
                counter <= counter + 1;
            end
        end else begin
            // Sub-Condition 2b: Decrement counter when train_taken is low
            // Ensure counter does not go below 0
            if (counter > 2'b00) begin
                counter <= counter - 1;
            end
        end
    end
    // Condition 3 is implicit: If train_valid is low, counter remains unchanged
end

// Step 4: Output Assignment
// Assign the counter value to the output state
assign state = counter;

endmodule
module TopModule(
    input  clk,
    input  areset,
    input  train_valid,
    input  train_taken,
    output reg [1:0] state
);

// Implementation Step 1: Declare the module TopModule with the specified interface
// (Already done in the module declaration above)

// Implementation Step 2: Declare a 2-bit register to store the counter value
reg [1:0] counter;

// Implementation Step 3: Implement the counter increment logic
// When train_valid = 1 and train_taken = 1, increment the counter (up to a maximum of 3)
// Implementation Step 4: Implement the counter decrement logic
// When train_valid = 1 and train_taken = 0, decrement the counter (down to a minimum of 0)
// Implementation Step 5: Implement the counter hold logic
// When train_valid = 0, keep the counter value unchanged
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Implementation Step 6: Implement the asynchronous reset logic
        // On the positive edge of areset, reset the counter to 2'b01 (weakly not-taken)
        counter <= 2'b01;
    end else begin
        if (train_valid) begin
            if (train_taken) begin
                // Implementation Step 3: Increment the counter (up to a maximum of 3)
                if (counter < 3) begin
                    counter <= counter + 1;
                end
            end else begin
                // Implementation Step 4: Decrement the counter (down to a minimum of 0)
                if (counter > 0) begin
                    counter <= counter - 1;
                end
            end
        end else begin
            // Implementation Step 5: Keep the counter value unchanged
            counter <= counter;
        end
    end
end

// Implementation Step 7: Assign the counter value to the output state
assign state = counter;

endmodule
// Step 1: Declare the module and its ports
module TopModule(
    input  clk,
    input  areset,
    input  train_valid,
    input  train_taken,
    output [1:0] state
);

// Step 2: Define the counter and its behavior
reg [1:0] counter; // 2-bit register to hold the counter value

// Step 3: Implement the counter logic
always @(posedge clk or posedge areset) begin
    // Step 4: Implement the reset logic
    if (areset) begin
        // Reset the counter to the "weakly not-taken" state (2'b01)
        counter <= 2'b01;
    end else begin
        // Step 3: Implement the counter logic
        if (train_valid) begin
            if (train_taken) begin
                // Increment the counter when train_valid = 1 and train_taken = 1
                if (counter < 3) begin
                    counter <= counter + 1;
                end
            end else begin
                // Decrement the counter when train_valid = 1 and train_taken = 0
                if (counter > 0) begin
                    counter <= counter - 1;
                end
            end
        end
    end
end

// Step 5: Assign the output state
assign state = counter;

endmodule
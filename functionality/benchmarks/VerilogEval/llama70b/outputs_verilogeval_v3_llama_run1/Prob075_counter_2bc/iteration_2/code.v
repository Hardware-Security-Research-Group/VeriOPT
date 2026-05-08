// Step 1: Define the module and its ports
module TopModule(
    input  clk, 
    input  areset, 
    input  train_valid, 
    input  train_taken, 
    output [1:0] state
);

// Step 2: Initialize the counter and define its behavior
reg [1:0] counter; // Initialize the counter as a 2-bit register
initial counter = 2'b01; // Initialize the counter to 2'b01 (weakly not-taken) on reset

// Step 3: Implement the counter logic
always @(posedge clk or areset) begin
    // Step 3.1: Check if areset is low (asynchronous reset)
    if (!areset) begin
        // Step 3.1.1: Reset the counter to 2'b01 (weakly not-taken) on reset
        counter = 2'b01; // Fix: Changed to areset to trigger asynchronous reset
    end else begin
        // Step 3.2: Check if train_valid is high
        if (train_valid) begin
            // Step 3.2.1: Check if train_taken is high
            if (train_taken) begin
                // Step 3.2.1.1: Increment the counter
                counter = counter + 1;
                // Step 3.2.1.2: Check if the counter has exceeded the maximum value (3)
                if (counter > 3) counter = 3; // Saturate the counter at 3
            end else begin
                // Step 3.2.2: Decrement the counter
                counter = counter - 1;
                // Step 3.2.2.1: Check if the counter has gone below the minimum value (0)
                if (counter < 0) counter = 0; // Saturate the counter at 0
            end
        end else begin
            // Step 3.3: Do nothing, keep the counter unchanged when train_valid is low
            // Fix: Added an else clause to handle the case when train_valid is low
        end
    end
end

// Step 4: Assign the counter value to the output port
assign state = counter; // Assign the counter value to the state output port

endmodule
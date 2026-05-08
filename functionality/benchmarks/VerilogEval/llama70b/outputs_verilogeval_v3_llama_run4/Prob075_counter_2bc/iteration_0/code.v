// Step 1: Declare the module and its ports
module TopModule(
    input  clk, 
    input  areset, 
    input  train_valid, 
    input  train_taken, 
    output [1:0] state
);

// Step 2: Define the counter logic
reg [1:0] counter; // Initialize the counter as a 2-bit register
always @(posedge clk or posedge areset) begin // Step 3: Implement the reset logic
    // Step 4: Define the state output
    if (areset) begin // Reset the counter to 2'b01 on a positive edge
        counter <= 2'b01;
    end else if (train_valid) begin // Check if training is valid
        if (train_taken) begin // Increment the counter if train_taken is 1
            if (counter < 3) begin // Step 6: Handle the saturation condition
                counter <= counter + 1;
            end
        end else begin // Decrement the counter if train_taken is 0
            if (counter > 0) begin // Step 6: Handle the saturation condition
                counter <= counter - 1;
            end
        end
    end
end

// Step 5: Implement the sequential logic
assign state = counter; // Assign the counter value to the state output

endmodule
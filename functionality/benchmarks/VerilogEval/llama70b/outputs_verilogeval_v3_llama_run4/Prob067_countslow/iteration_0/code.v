module TopModule(
    input clk,
    input reset,
    input slowena,
    output reg [3:0] q
);

// Step 1: Declare the module and its ports
// (Already done in the module declaration above)

// Step 2: Define the counter variable and reset logic
reg [3:0] counter; // Define a 4-bit register counter
always @(posedge clk) begin
    // Step 3: Implement the counter increment logic
    if (reset) begin // Check if reset is high
        // Step 2: Reset the counter to 0
        counter <= 4'd0;
    end else if (slowena) begin // Check if slowena is high
        // Increment the counter by 1
        if (counter == 4'd9) begin // Check if counter has reached its maximum value
            counter <= 4'd0; // Reset counter to 0
        end else begin
            counter <= counter + 1;
        end
    end
end

// Step 4: Assign the counter value to the output port q
always @(*) begin
    q = counter; // Assign the current value of counter to output port q
end

endmodule
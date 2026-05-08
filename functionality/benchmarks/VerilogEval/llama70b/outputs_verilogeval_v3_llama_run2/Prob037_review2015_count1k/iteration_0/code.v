module TopModule(
    input clk,
    input reset,
    output reg [9:0] q
);

// Step 1: Declare the module and its ports
// (already done in the module declaration)

// Step 2: Define the counter logic
reg [9:0] counter; // 10-bit register to store the counter value

// Step 3: Implement the counting logic
always @(posedge clk) begin
    // Step 3: Check if the reset signal is active
    if (reset) begin
        // Reset the counter value to 0
        counter <= 10'd0;
    end else if (counter == 10'd999) begin
        // If the counter value has reached its maximum value, reset it to 0
        counter <= 10'd0;
    end else begin
        // Otherwise, increment the counter value
        counter <= counter + 10'd1;
    end
end

// Step 4: Assign the counter value to the output signal
always @(*) begin
    // Assign the counter value to the output signal q
    q <= counter;
end

// Step 5: Handle the reset condition
// (already handled in the always block)

endmodule
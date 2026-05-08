module TopModule(
    input clk,
    input reset,
    output reg [3:0] q
);

// Step 2: Determine the counter type and its properties
// The counter should be a 4-bit binary counter
// The counter should count from 0 to 15, inclusive
// The counter should have a period of 16

// Step 3: Design the counter logic
// Use a 4-bit register to store the counter value
reg [3:0] counter;

// Step 4: Implement the reset logic
// The reset input is active high synchronous, meaning it should reset the counter value to 0 on the positive edge of the clock when the reset input is high
always @(posedge clk) begin
    // Step 4: Implement the reset logic
    // Check if the reset input is high and reset the counter value to 0 if true
    if (reset) begin
        // Reset the counter value to 0
        counter <= 4'd0;
    end else begin
        // Step 5: Implement the counter increment logic
        // Use a conditional statement to check if the counter value is less than 15
        if (counter < 4'd15) begin
            // If true, increment the counter value by 1
            counter <= counter + 1'd1;
        end else begin
            // If false, reset the counter value to 0
            counter <= 4'd0;
        end
    end
end

// Step 6: Assign the counter value to the output port
// Assign the counter value to the output port q (4 bits)
always @(*) begin
    // Assign the counter value to the output port q
    q <= counter;
end

endmodule
module TopModule(
    input  clk,
    input  reset,
    output reg [9:0] q
);

// Declare a reg variable to hold the current count value
reg [9:0] count;

// Declare a reg to synchronize the reset signal with the clock
reg reset_sync;

// Step 1: Synchronize the reset signal with the clock
// This is done to ensure that the reset is triggered on the positive edge of the clock
always @(posedge clk) begin
    reset_sync <= reset; // Synchronize the reset signal with the clock
end

// Step 2: Implement the logic to reset the counter and output
// This is done to ensure that the counter and output are reset when the reset signal is high
always @(posedge clk) begin
    // Step 2a: Check if the reset signal is high
    if (reset_sync) begin
        // Step 2b: Reset the counter and output to 0
        count <= 10'd0;
        q <= 10'd0;
    end else begin
        // Step 3: Implement the logic to increment the counter and update the output
        // This is done to ensure that the counter increments and the output updates correctly
        if (count < 10'd999) begin
            // Step 3a: Increment the counter
            count <= count + 10'd1;
            // Step 3b: Update the output
            q <= count + 10'd1;
        end else begin
            // Step 4: Implement the logic to wrap around the counter to 0
            // This is done to ensure that the counter wraps around to 0 after reaching the maximum count value
            count <= 10'd0;
            // Step 4a: Update the output
            q <= 10'd0;
        end
    end
end

endmodule
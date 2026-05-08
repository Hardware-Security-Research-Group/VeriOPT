module TopModule(
    input  clk,
    input  reset,
    output reg [9:0] q
);

// Declare a reg variable to hold the current count value
reg [9:0] count;

// Step 1: Implement the logic to reset the counter and output
// This is done to ensure that the counter and output are reset when the reset signal is high
always @(posedge clk) begin
    // Step 1a: Check if the reset signal is high
    // Fix: Removed the reset_sync signal and used the reset signal directly
    if (reset) begin
        // Step 1b: Reset the counter and output to 0
        count <= 10'd0;
        q <= 10'd0;
    end else begin
        // Step 2: Implement the logic to increment the counter and update the output
        // This is done to ensure that the counter increments and the output updates correctly
        if (count < 10'd999) begin
            // Step 2a: Increment the counter
            count <= count + 10'd1;
            // Step 2b: Update the output
            // Fix: Changed the output logic to q <= count; to match the expected behavior
            q <= count;
        end else begin
            // Step 3: Implement the logic to wrap around the counter to 0
            // This is done to ensure that the counter wraps around to 0 after reaching the maximum count value
            count <= 10'd0;
            // Step 3a: Update the output
            q <= 10'd0;
        end
    end
end

endmodule
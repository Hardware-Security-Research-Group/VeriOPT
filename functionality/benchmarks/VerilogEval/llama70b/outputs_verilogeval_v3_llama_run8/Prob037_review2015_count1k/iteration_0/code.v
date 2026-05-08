module TopModule(
    input  clk,
    input  reset,
    output reg [9:0] q
);

// Step 1: Declare the counter variable to hold the current count value
reg [9:0] count;

// Step 3: Implement the reset logic to reset the counter to 0 when the reset input is high
always @(posedge clk) begin
    // Step 3a: Check the reset condition and reset the counter to 0
    if (reset) begin
        count <= 10'd0;
    end else begin
        // Step 4: Implement the logic to increment the counter on each positive edge of the clock
        // Step 4a: Check the condition for incrementing the counter
        if (count < 10'd999) begin
            // Step 4b: Increment the counter
            count <= count + 10'd1;
        end else begin
            // Step 4c: Wrap around the counter to 0 after reaching the maximum count value of 999
            count <= 10'd0;
        end
    end
end

// Step 5: Assign the current count value to the output q
always @(posedge clk) begin
    // Step 5a: Assign the current count value to the output q
    q <= count;
end

endmodule
module TopModule(
    input clk,
    input reset,
    output reg [3:0] q
);

// Step 1: Declare the module and its ports
// Input clk: clock signal
// Input reset: reset signal (active high)
// Output q: 4-bit output representing the decade counter value

// Step 2: Define the counter logic
reg [3:0] count; // Define a 4-bit register to store the current counter value
always @(posedge clk) begin
    // Step 2: Increment the counter value by 1 on each positive edge of the clock signal
    if (reset) begin // Step 3: Implement the reset logic
        // Initialize the counter value to 1 when the reset signal is active high
        count <= 4'd1;
    end else if (count == 4'd10) begin // Step 5: Implement the counter wrapping logic
        // Wrap the counter value around to 1 when it reaches 10
        count <= 4'd1;
    end else begin
        count <= count + 1;
    end
end

// Step 4: Assign the output
always @(*) begin
    // Assign the current counter value to the output q
    q = count;
end

endmodule
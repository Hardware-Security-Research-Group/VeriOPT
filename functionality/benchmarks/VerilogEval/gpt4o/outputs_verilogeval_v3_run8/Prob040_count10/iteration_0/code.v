module TopModule (
    input clk,         // Clock input
    input reset,       // Synchronous active-high reset
    output reg [3:0] q // 4-bit output for the counter
);

// Parameter to define the maximum count value
parameter MAX_COUNT = 4'd9;

// Register to hold the current count value
reg [3:0] counter;

// Always block for synchronous logic with clock and reset
always @(posedge clk) begin
    // Implementation Step 3: Check for synchronous reset
    if (reset) begin
        // Step 3a: If reset is high, set counter to 0
        counter <= 4'd0;
    end else begin
        // Step 4: Counting logic when reset is not asserted
        if (counter == MAX_COUNT) begin
            // Step 4a: If counter reaches MAX_COUNT, reset to 0
            counter <= 4'd0;
        end else begin
            // Step 4b: Otherwise, increment the counter
            counter <= counter + 1;
        end
    end
end

// Step 5: Assign the counter value to the output q
assign q = counter;

endmodule
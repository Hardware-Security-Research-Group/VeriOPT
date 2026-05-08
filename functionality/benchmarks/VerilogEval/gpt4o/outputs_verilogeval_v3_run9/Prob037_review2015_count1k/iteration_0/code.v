module TopModule (
    input clk,         // Clock input
    input reset,       // Active high synchronous reset
    output reg [9:0] q // 10-bit output for the counter value
);

// Declare a 10-bit register to hold the current count value
reg [9:0] counter;

// Always block for counter logic, triggered on the positive edge of the clock
always @(posedge clk) begin
    // Step 3a: Check for reset condition
    if (reset) begin
        // Set counter to 0 on reset
        counter <= 10'b0;
    end else begin
        // Step 3b: Counting logic
        if (counter == 10'd999) begin
            // If counter reaches 999, wrap around to 0
            counter <= 10'b0;
        end else begin
            // Otherwise, increment the counter
            counter <= counter + 1'b1;
        end
    end
end

// Step 4: Assign the current value of counter to the output q
assign q = counter;

endmodule
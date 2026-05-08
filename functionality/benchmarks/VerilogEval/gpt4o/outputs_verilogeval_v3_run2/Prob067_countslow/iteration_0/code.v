module TopModule (
    input clk,         // Clock input
    input reset,       // Active high synchronous reset
    input slowena,     // Enable signal for counter increment
    output reg [3:0] q // 4-bit output representing the counter value
);

// Step 2: Declare the Counter Register
reg [3:0] counter; // 4-bit register to hold the current count value

// Step 3: Implement Sequential Logic
always @(posedge clk) begin
    // Step 3b: Check for reset condition
    if (reset) begin
        counter <= 4'd0; // Reset the counter to 0
    end
    // Step 3c: Check for slowena and increment counter
    else if (slowena) begin
        // Step 3d: Increment counter and wrap around at 10
        if (counter == 4'd9) begin
            counter <= 4'd0; // Wrap around to 0 when counter is 9
        end else begin
            counter <= counter + 4'd1; // Increment counter
        end
    end
end

// Step 4: Assign the Counter Value to Output
assign q = counter; // Continuously assign the counter value to output

endmodule
module TopModule (
    input clk,        // Clock signal
    input reset,      // Active high reset signal
    output reg [3:0] q // 4-bit output representing the counter value
);

// Register to store the current count value
reg [3:0] counter;

// Always block for sequential logic, triggered on the positive edge of the clock
always @(posedge clk) begin
    // Step 3: Reset Logic
    if (reset) begin
        // If reset is high, set the counter to 0
        counter <= 4'b0000;
    end else begin
        // Step 4: Counting Logic
        // Increment the counter by 1
        counter <= counter + 1;
    end
end

// Step 5: Output Assignment
// Assign the value of the counter to the output q
assign q = counter;

endmodule
module TopModule (
    input clk,      // Clock input
    input reset,    // Active high synchronous reset
    output reg [9:0] q  // 10-bit output for the counter value
);

// Step 2: Parameterization
// Define a parameter for the maximum count value (999)
parameter MAX_COUNT = 10'd999;

// Step 3: Register Declaration
// Declare a 10-bit register to hold the current count value
reg [9:0] count;

// Step 4: Synchronous Logic for Counting
// Implement an always block triggered on the positive edge of the clock
always @(posedge clk) begin
    // Inside this block, include the synchronous reset logic
    if (reset) begin
        // If reset is active, set the count register to 0
        count <= 10'd0;
    end else begin
        // Otherwise, increment the count register if the count is less than 999
        if (count < MAX_COUNT) begin
            count <= count + 10'd1;
        end else begin
            // If the count reaches 999, reset it back to 0
            count <= 10'd0;
        end
    end
end

// Step 5: Output Assignment
// Assign the value of the count register to the 10-bit output q
assign q = count;

endmodule
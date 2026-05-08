// Step 1: Declare parameters and registers
module TopModule (
    input  clk,
    input  reset,
    input  slowena,
    output reg [3:0] q // Output port to store the count value
);

// Declare parameters for counter width and maximum count value
parameter COUNTER_WIDTH = 4;
parameter MAX_COUNT = 9;

// Step 2: Implement reset and initialization
always @(posedge clk or negedge reset) begin
    // Step 3: Reset counter to 0 when reset input is low
    if (~reset) begin
        // Initialize q register to 0
        q <= 4'd0; // Reset q to 0 when reset is low
    end else begin
        // Step 4: Increment q register by 1 when slowena input is high
        if (slowena) begin
            // Step 5: Check if current count value is equal to maximum count value (9)
            if (q == MAX_COUNT) begin
                // Reset q register to 0
                q <= 4'd0; // Reset q to 0 when it reaches MAX_COUNT
            end else begin
                // Increment q register by 1
                q <= q + 4'd1; // Increment q by 1 when slowena is high
            end
        end else begin
            // Do not change q when slowena is low
            q <= q; // Hold q at its current value when slowena is low
        end
    end
end

// No additional code is needed as the output is already assigned to q
// FIX: Changed sensitivity list to posedge clk or negedge reset to handle asynchronous reset
// FIX: Handled reset signal inside the always block
// FIX: Added comments to explain the code

endmodule
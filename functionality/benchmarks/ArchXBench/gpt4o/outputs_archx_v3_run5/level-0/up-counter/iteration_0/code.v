module up_counter8(
    input clk,    // Clock signal
    input rst,    // Synchronous active-high reset
    output reg [7:0] count  // 8-bit output for the counter value
);

// Step 2: Register Declaration
// Declare an 8-bit register 'count' to store the current counter value.
// This has already been defined in the output port declaration as 'output reg [7:0] count'.

// Step 3: Synchronous Process
// Use an always block triggered on the rising edge of clk to implement the counter.
always @(posedge clk) begin
    // Step 4: Reset Logic
    // Check if the reset signal is active (synchronous active-high reset).
    if (rst) begin
        // If reset is active, set the counter to 0.
        count <= 8'b00000000;  // Reset the counter
    end else begin
        // Step 5: Counter Logic
        // If reset is not active, increment the counter by 1.
        count <= count + 1'b1;  // Increment the counter
    end
end

// Step 6: Assign Output
// The 'count' register is directly assigned to the output port 'count'
// which is handled by the 'output reg' declaration.

endmodule
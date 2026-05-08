module TopModule(
    input clk,
    input reset,
    output [9:0] q
);

// Step 1: Declare the module
// Module TopModule is declared with the specified input and output ports.
// The module has an input port clk for the clock signal.
// The module has an input port reset for the reset signal.
// The module has an output port q with a width of 10 bits.

// Step 2: Define the counter
// Define a 10-bit counter to count from 0 to 999.
reg [9:0] counter; // Define the counter as a reg with a width of 10 bits.

// Step 3: Implement the counting logic
// Implement the counting logic to increment the counter on each positive edge of the clock.
always @(posedge clk) begin
    // Step 4: Implement the reset logic
    // Implement the reset logic to reset the counter to 0 when the reset signal is high.
    if (reset) begin
        // Reset the counter to 0 on the positive edge of the clock when the reset signal is high.
        counter <= 10'd0; // Reset the counter to 0.
    end else if (counter == 10'd999) begin
        // Implement the counting logic
        // The counter should wrap around to 0 when it reaches 1000.
        counter <= 10'd0; // Wrap around to 0 when the counter reaches 1000.
    end else begin
        // Implement the counting logic
        // The counter should be incremented by 1 on each positive edge of the clock.
        counter <= counter + 10'd1; // Increment the counter by 1.
    end
end

// Step 5: Assign the output
// Assign the counter value to the output port q.
assign q = counter; // Assign the counter value to the output port q.

endmodule
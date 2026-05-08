module TopModule(
    input  clk,
    input  reset,
    output [9:0] q
);

// Step 1: Declare the module and its ports
// The module "TopModule" has been declared with input ports "clk" and "reset", and output port "q" which is a 10-bit signal.

// Step 2: Define the counter logic
// Define a 10-bit register to store the counter value.
reg [9:0] counter;

// Step 3: Implement the reset logic
// Use an always block to increment the counter on every positive edge of the clock, and reset the counter to 0 when the reset signal is high.
always @(posedge clk) begin
    // Check if the reset signal is high
    if (reset) begin
        // Reset the counter to 0
        counter <= 10'd0;
    end else begin
        // Increment the counter
        if (counter == 10'd999) begin
            // If the counter has reached 999, reset it to 0
            counter <= 10'd0;
        end else begin
            // Otherwise, increment the counter
            counter <= counter + 10'd1;
        end
    end
end

// Step 4: Assign the output
// Assign the output "q" to the value of the counter.
assign q = counter;

endmodule
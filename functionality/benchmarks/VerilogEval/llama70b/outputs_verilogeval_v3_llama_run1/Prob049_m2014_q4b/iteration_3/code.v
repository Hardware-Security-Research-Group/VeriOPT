module TopModule(
    input clk,
    input ar,
    input d,
    output reg q
);

// Step 1: Declare the module and ports
// The module name is TopModule, and the ports are clk, ar, d, and q

// Step 2: Determine the reset condition
// The asynchronous reset signal "ar" should reset the output q to 0 when it is low (active low)
// Fix: Use a single always block to handle both the asynchronous reset and the positive edge of the clock signal "clk"
always @(posedge clk or negedge ar) begin
    // Check if the asynchronous reset signal "ar" is low
    if (~ar) begin
        // Step 4: Handle the asynchronous reset
        // When the asynchronous reset "ar" is active (low), the output q should be immediately reset to 0, regardless of the clock signal "clk"
        q <= 0; // Reset the output q to 0 on asynchronous reset
    end else if (posedge clk) begin
        // Step 3: Implement the D flip flop logic
        // The D flip flop should be positive edge triggered, meaning it captures the input data "d" on the rising edge of the clock signal "clk"
        q <= d; // Update the output q with the input data d on the rising edge of the clock signal "clk"
    end
end

endmodule
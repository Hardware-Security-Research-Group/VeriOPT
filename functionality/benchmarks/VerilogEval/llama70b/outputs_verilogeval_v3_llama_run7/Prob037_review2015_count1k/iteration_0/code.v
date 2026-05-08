module TopModule(
    input clk,
    input reset,
    output [9:0] q
);

// Step 1: Declare the module
// Module TopModule is declared with input ports clk and reset, and output port q

// Step 2: Define the counter register
reg [9:0] count; // 10-bit register to store the count value

// Step 3: Initialize the counter
// Initialize the counter to 0 when the reset signal is high
always @(posedge clk) begin
    if (reset) begin
        // Step 3: Reset the counter to 0 when reset is high
        count <= 10'd0;
    end else begin
        // Step 4: Increment the counter by 1 on every positive edge of the clk signal
        if (count == 10'd999) begin
            // Step 5: Check if the counter has reached the maximum count value (1000)
            count <= 10'd0; // Reset the counter to 0
        end else begin
            count <= count + 10'd1; // Increment the counter
        end
    end
end

// Step 6: Assign the output
// Assign the count value to the output port q
assign q = count;

endmodule
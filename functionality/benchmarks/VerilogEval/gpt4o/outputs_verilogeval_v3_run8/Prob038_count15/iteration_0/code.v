module TopModule (
    input clk,         // Step 1: Input clock signal
    input reset,       // Step 1: Input reset signal (active high)
    output reg [3:0] q // Step 1: 4-bit output representing the current counter value
);

// Step 2: Declare a 4-bit register to hold the current count value
reg [3:0] counter;

// Step 3: Implement synchronous logic to trigger on the positive edge of the clock
always @(posedge clk) begin
    // Step 4: Check for the reset condition
    if (reset) begin
        // If reset is high, reset the counter to 0
        counter <= 4'b0000;
    end else begin
        // Step 5: Counting logic
        // Increment the counter by 1
        counter <= counter + 1;
    end
end

// Step 6: Output assignment
// Assign the current counter value to the output 'q'
assign q = counter;

endmodule
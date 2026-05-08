module TopModule(
    input clk,          // Clock input
    input reset,        // Synchronous active high reset
    output reg [3:0] q  // 4-bit output for the decade counter
);

// Register Declaration
// Declare a 4-bit register to hold the current count value
reg [3:0] counter;

// Always Block for Counter Logic
// This block is triggered on the positive edge of the clock
always @(posedge clk) begin

    // Synchronous Reset Logic
    // Check if the reset signal is high
    if (reset) begin
        // If reset is high, set the counter to 0
        counter <= 4'b0000;
    end
    else begin
        // Counter Increment Logic
        // If reset is not high, increment the counter
        if (counter == 4'b1001) begin
            // If the counter reaches 9, reset it to 0
            counter <= 4'b0000;
        end
        else begin
            // Otherwise, increment the counter
            counter <= counter + 1;
        end
    end
end

// Output Assignment
// Assign the value of the counter to the output q
assign q = counter;

endmodule
// Step 1: Define the Module Interface
module TopModule(
    input clk, 
    input reset, 
    output [3:0] q
);

// Step 2: Determine the Counter Requirements
// The counter should count from 0 to 9 (inclusive) with a period of 10.
// The counter should reset to 0 when the reset input is high.

// Step 3: Choose a Counter Type
// Since the counter needs to count from 0 to 9, a 4-bit binary counter can be used to represent the count values (0 to 9).
reg [3:0] count;

// Step 4: Design the Counter Logic
// Use a 4-bit register to store the count value.
// Use a sequential logic block to increment the count value on each positive edge of the clock.
// Step 5: Implement the Counter
always @(posedge clk) begin
    // Step 7: Consider the Synchronous Reset
    // Ensure that the reset logic is synchronous, meaning that it only resets the counter on the positive edge of the clock when the reset input is high.
    if (reset) begin
        // Reset the counter to 0 when the reset input is high
        count <= 4'd0;
    end else begin
        // Increment the counter value on each positive edge of the clock
        if (count == 4'd9) begin
            count <= 4'd0;
        end else begin
            count <= count + 1;
        end
    end
end

// Step 6: Assign the Output
// Assign the count value to the output port q
assign q = count;

endmodule
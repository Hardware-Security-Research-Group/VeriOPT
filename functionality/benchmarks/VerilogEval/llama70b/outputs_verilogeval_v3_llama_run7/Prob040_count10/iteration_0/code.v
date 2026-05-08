// Step 1: Define the module interface
module TopModule(
    input clk, // clock signal
    input reset, // reset signal, active high
    output [3:0] q // 4-bit output representing the count value
);

// Step 2: Determine the counter's behavior
// The counter should count from 0 to 9 (inclusive) with a period of 10 clock cycles.
// The counter should reset to 0 when the reset input is high.

// Step 3: Choose a suitable data type for the counter
reg [3:0] counter; // 4-bit register to store the count value

// Step 4: Implement the counter logic
always @(posedge clk) begin
    // If the reset signal is high, reset the counter to 0 (Step 5: Implement the reset logic)
    if (reset) begin
        // Step 4: Reset the counter to 0
        counter <= 4'd0;
    end else begin
        // If the counter reaches 10, wrap it around to 0
        if (counter == 4'd9) begin
            // Step 4: Wrap the counter around to 0
            counter <= 4'd0;
        end else begin
            // Increment the counter by 1
            counter <= counter + 1'b1;
        end
    end
end

// Step 6: Assign the counter value to the output port
assign q = counter; // Assign the current value of the counter to the output port q

endmodule
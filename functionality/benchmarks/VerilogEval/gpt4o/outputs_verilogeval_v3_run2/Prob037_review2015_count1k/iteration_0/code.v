module TopModule(
    input clk,            // Input clock signal
    input reset,          // Input reset signal (active high)
    output reg [9:0] q    // 10-bit output representing the counter value
);

// Step 2: Register Declaration
reg [9:0] counter;       // 10-bit register to hold the counter value

// Step 3: Always block for Counter Logic
always @(posedge clk) begin
    // Handling reset within the clock-sensitive always block
    if (reset) begin
        // Reset condition: set the counter to 0 when reset is high
        counter <= 10'b0;
    end else begin
        // Normal operation: Increment the counter
        if (counter == 10'd999) begin
            // If counter reaches 999, reset it to 0 for cyclic counting
            counter <= 10'b0;
        end else begin
            // Otherwise, increment the counter by 1
            counter <= counter + 1'b1;
        end
    end
end

// Step 4: Output Assignment
// Assign the current value of the counter to the output q
assign q = counter;

endmodule
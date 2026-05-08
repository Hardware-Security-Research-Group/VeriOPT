module TopModule(
    input  clk,
    input  reset,
    output [9:0] q
);

// Step 1: Declare the module and its ports (already done in the module declaration)

// Step 2: Define the counter logic
reg [9:0] counter; // Initialize a 10-bit register to store the counter value
always @(posedge clk) begin
    // Step 3: Implement the reset logic
    if (reset) begin // Check if the reset signal is active high
        counter <= 10'd0; // Reset the counter value to 0
    end else begin
        // Implement the counter logic to increment the counter value on every positive edge of the clock signal (clk)
        if (counter == 10'd999) begin
            counter <= 10'd0; // Reset the counter value to 0 if it reaches 999
        end else begin
            counter <= counter + 1; // Increment the counter value
        end
    end
end

// Step 4: Assign the counter value to the output port
assign q = counter; // Assign the counter value to the output port q (10 bits)

// Step 5: Handle the counter overflow (already handled in the counter logic)

endmodule
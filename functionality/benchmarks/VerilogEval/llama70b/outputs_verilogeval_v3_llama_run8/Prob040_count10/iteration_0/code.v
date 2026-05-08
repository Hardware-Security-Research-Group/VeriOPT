module TopModule(
    input clk,
    input reset,
    output reg [3:0] q
);

// Step 1: Declare the module and its ports
// The module name is TopModule with input ports clk and reset, and output port q

// Step 2: Define the counter variable
reg [3:0] count; // Define a 4-bit register count to store the current count value

// Step 3: Implement the reset logic
// Create a synchronous reset logic that resets the count variable to 0 when the reset input is high
always @(posedge clk) begin
    // Step 3: Implement the reset logic
    if (reset) begin
        // Reset the count variable to 0 when the reset input is high
        count <= 4'd0;
    end else begin
        // Step 4: Implement the counting logic
        // Increment the count variable by 1 on every positive edge of the clock
        if (count == 4'd9) begin
            // Reset the count variable to 0 when it reaches 9
            count <= 4'd0;
        end else begin
            // Increment the count variable by 1
            count <= count + 1;
        end
    end
end

// Step 5: Assign the output
// Assign the value of the count variable to the output port q
always @(*) begin
    // Assign the count value to the output port q
    q = count;
end

endmodule
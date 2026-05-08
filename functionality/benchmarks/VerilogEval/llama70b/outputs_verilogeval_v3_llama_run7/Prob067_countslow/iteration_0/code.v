// Step 1: Declare the module and its ports
module TopModule(
    input clk,
    input reset,
    input slowena,
    output reg [3:0] q
);

// Step 2: Define the counter variable
reg [3:0] count; // 4-bit register variable to store the count value

// Step 3: Implement the reset logic
// Step 4: Implement the counting logic
// Step 5: Implement the wrap-around logic
// Step 6: Assign the output
// Step 7: Handle the clock and reset signals
always @(posedge clk) begin
    // Step 3: Implement the reset logic
    if (reset) begin
        // Reset the counter to 0 when the reset input is high
        count <= 4'd0;
    end
    // Step 4: Implement the counting logic
    else if (slowena && count < 4'd9) begin
        // Increment the counter when the slowena input is high and the counter is not at its maximum value (9)
        count <= count + 1'd1;
    end
    // Step 5: Implement the wrap-around logic
    else if (slowena && count == 4'd9) begin
        // Wrap the counter around to 0 when it reaches its maximum value (9)
        count <= 4'd0;
    end
end

// Step 6: Assign the output
always @(*) begin
    // Assign the counter value to the output port q
    q <= count;
end

endmodule
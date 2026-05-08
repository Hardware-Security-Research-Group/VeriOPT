module TopModule(
    input clk,
    input reset,
    output reg [3:0] q
);

// Step 2: Define the counter variable
reg [3:0] count;

// Step 1: Declare the module and ports (already done above)

// Step 3 & 6: Implement the reset logic (synchronous reset)
// Step 4: Implement the counting logic
always @(posedge clk) begin
    // Step 3 & 6: Implement the reset logic (synchronous reset)
    if (reset) begin
        // Reset the counter variable to 0
        count <= 4'd0;
    end else begin
        // Step 4: Implement the counting logic
        if (count == 4'd9) begin
            // If the counter variable reaches 9, reset it to 0 on the next clock edge
            count <= 4'd0;
        end else begin
            // Increment the counter variable by 1
            count <= count + 1;
        end
    end
end

// Step 5: Assign the counter value to the output port
always @(*) begin
    // Assign the counter variable value to the output port q
    q = count;
end

endmodule
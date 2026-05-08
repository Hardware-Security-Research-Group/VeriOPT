module TopModule(
    input clk,
    input reset,
    output reg [3:0] q
);

// Step 2: Define the counter variable and its initial value
reg [3:0] count = 4'd0;

// Step 3: Implement the reset logic
// Step 4: Implement the counting logic
always @(posedge clk) begin
    // Step 3: Implement the reset logic
    if (reset) begin
        // Reset the count register to 0
        count <= 4'd0;
    end else begin
        // Step 4: Implement the counting logic
        if (count < 4'd9) begin
            // Increment the count register by 1
            count <= count + 4'd1;
        end else begin
            // Reset the count register to 0
            count <= 4'd0;
        end
    end
end

// Step 5: Assign the output signal q
// Step 6: Implement the synchronous reset (already implemented in the always block)
assign q = count;

endmodule
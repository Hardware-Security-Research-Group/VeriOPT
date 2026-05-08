module TopModule(
    input clk, 
    input reset, 
    output reg [3:0] q
);

// Step 1: Declare the Module (already done above)

// Step 2: Initialize the Counter
reg [3:0] count; // 4-bit register to store the count value

// Step 3: Implement the Counter Logic
always @(posedge clk) begin
    // Check if reset is high, if so reset the counter to 0
    if (reset) begin
        // Step 4: Implement the Reset Logic
        count <= 4'd0; // reset the counter to 0
    end else begin
        // If count is 9, wrap it around to 0
        if (count == 4'd9) begin
            // Step 6: Implement the Counter Wrap-Around
            count <= 4'd0; // wrap around to 0
        end else begin
            count <= count + 1; // increment the counter
        end
    end
end

// Step 5: Assign the Output
always @(*) begin
    // Assign the count value to the output port q
    q <= count;
end

endmodule
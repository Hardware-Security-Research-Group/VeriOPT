// Step 1: Define the module interface
module TopModule(
    input clk, 
    input reset, 
    output reg [3:0] q
);

// Step 2: Determine the counter implementation
// We will use a synchronous binary counter
reg [3:0] counter; // 4-bit counter

// Step 3: Implement the counter logic
always @(posedge clk) begin
    // Step 5: Add reset logic
    if (reset) begin
        // Reset the counter to 0 when reset is high
        counter <= 4'd0;
    end else begin
        // Step 6: Define the counter's period
        if (counter == 4'd9) begin
            // Wrap around to 0 after reaching 9
            counter <= 4'd0;
        end else begin
            // Increment the counter
            counter <= counter + 4'd1;
        end
    end
end

// Step 4: Implement the counter's output logic
always @(*) begin
    // Assign the counter value to the output port q
    q = counter;
end

endmodule
module TopModule (
    input wire clk,       // Clock signal
    input wire reset,     // Active high synchronous reset
    output reg [3:0] q    // 4-bit output representing the current count
);

// Parameter to define the maximum count value
parameter MAX_COUNT = 4'd9;

// Register to store the current count value
reg [3:0] count;

// Always block for counter logic, triggered on the positive edge of the clock
always @(posedge clk) begin
    // Step 4: Implement synchronous reset logic
    if (reset) begin
        // If reset is active, set count to 0
        count <= 4'd0;
    end else begin
        // Step 5: Implement counting logic
        if (count == MAX_COUNT) begin
            // If count reaches MAX_COUNT (9), reset it to 0
            count <= 4'd0;
        end else begin
            // Otherwise, increment the count by 1
            count <= count + 1;
        end
    end
end

// Step 6: Assign the counter value to the output
assign q = count;

endmodule
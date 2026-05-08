module TopModule (
    input clk,          // Input clock signal
    input reset,        // Synchronous active high reset signal
    output reg [3:0] q  // 4-bit output to hold the current count value
);

// Parameter declaration for maximum count value
parameter MAX_COUNT = 4'b1010;  // Decimal 10

// Register declaration for counting
reg [3:0] count;

// Always block for counting logic
always @(posedge clk) begin
    // Step 4: Check for the reset signal
    if (reset) begin
        // Step 4a: If reset is high, set count to 1
        count <= 4'b0001;  // Decimal 1
    end else begin
        // Step 4b: Implement counting logic
        if (count == MAX_COUNT) begin
            // Step 4b-i: If count equals MAX_COUNT, reset to 1
            count <= 4'b0001;  // Decimal 1
        end else begin
            // Step 4b-ii: Otherwise, increment count
            count <= count + 1;
        end
    end
end

// Step 5: Assign the current count value to output q
assign q = count;

endmodule
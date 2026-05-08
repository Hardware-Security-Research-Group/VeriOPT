module counter_12 (
    input wire rst_n,       // Reset signal (active low)
    input wire clk,         // Clock signal
    input wire valid_count, // Signal to enable counting
    output reg [3:0] out    // 4-bit output representing the current count value
);

// Step 2: Declare the Registers
// Register to hold the count value
reg [3:0] count;

// Step 3: Implement the Always Block
// Always block to implement the counting logic
always @(posedge clk or negedge rst_n) begin
    // Step 4: Reset Logic
    if (!rst_n) begin
        count <= 4'b0000; // Reset count to 0 when reset is active
    end
    // Step 5: Counting Logic
    else if (valid_count) begin
        if (count == 4'd11) begin
            count <= 4'b0000; // Wrap around to 0 if maximum count is reached
        end else begin
            count <= count + 1; // Increment count by 1
        end
    end
    // If valid_count is 0, the count remains unchanged
end

// Step 6: Output Assignment
assign out = count; // Assign the current count value to the output

endmodule
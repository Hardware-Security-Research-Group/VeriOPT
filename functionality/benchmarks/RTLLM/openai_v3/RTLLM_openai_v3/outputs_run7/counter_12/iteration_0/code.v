// Module Declaration
module counter_12 (
    input wire rst_n,        // Reset signal (active low)
    input wire clk,          // Clock signal
    input wire valid_count,  // Signal to enable counting
    output reg [3:0] out     // 4-bit output representing the current count value
);

// Register Declaration
reg [3:0] count;  // 4-bit register to hold the current count value

// Always Block for Counting Logic
always @(posedge clk or negedge rst_n) begin
    // Reset Logic
    if (!rst_n) begin
        // If reset is active, set the count register to 0
        count <= 4'b0000;
    end else begin
        // Counting Logic
        if (valid_count) begin
            // If valid_count is active, increment the count
            if (count == 4'd11) begin
                // If count reaches 11, wrap around to 0
                count <= 4'b0000;
            end else begin
                // Otherwise, increment the count
                count <= count + 1'b1;
            end
        end
        // If valid_count is not active, maintain the current count
    end
end

// Output Assignment
assign out = count;  // Assign the value of the count register to the output

endmodule
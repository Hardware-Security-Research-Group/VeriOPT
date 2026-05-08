module TopModule (
    input clk,          // Clock input
    input reset,        // Active high synchronous reset
    output reg [3:0] q  // 4-bit output representing the count
);

// Register Declaration
reg [3:0] counter; // 4-bit register to store the current count value

// Counting Logic - Always block triggered by the positive edge of clk and reset
always @(posedge clk) begin
    // Check for reset condition
    if (reset) begin
        counter <= 4'b0000; // Reset counter to 0
    end else begin
        // Increment the counter
        if (counter == 4'b1001) begin
            counter <= 4'b0000; // Reset counter to 0 when it reaches 10
        end else begin
            counter <= counter + 1'b1; // Increment the counter by 1
        end
    end
end

// Output Assignment - Continuously assign the counter value to output q
assign q = counter;

endmodule
// Module TopModule with the specified interface
module TopModule (
    input  clk,
    input  reset,
    output reg [3:0] q
);

// Declare the registers
reg [3:0] q; // 4-bit register to store the counter value

// Implement the counting logic and reset logic
always @(posedge clk) begin
    // Check if the reset input is active high
    if (reset) begin
        // Reset the counter value to 0
        // Fix: Removed the unnecessary assignment of q = q;
        q <= 4'd0;
    end else begin
        // Increment the counter value on the positive edge of the clock clk
        // Use a conditional statement to check if the counter value has reached 15
        if (q == 4'd15) begin
            // Reset the counter value to 0
            q <= 4'd0;
        end else begin
            // Increment the counter value
            q <= q + 1;
        end
    end
end

endmodule
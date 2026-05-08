module TopModule (
    input clk,
    input reset,
    input [31:0] in,
    output reg [31:0] out
);

// Declare a 32-bit register to store the previous state of 'in'
// Fix: Ensure 'in_prev' is properly reset and synchronized
reg [31:0] in_prev;

// Step 3: Sequential Logic for Output Register
// Implement an always block triggered by the positive edge of the clk
always @(posedge clk) begin
    if (reset) begin
        // Fix: Ensure comprehensive reset logic for all states
        // If reset is active high, set out to 0 and reset previous input state
        out <= 32'b0;
        in_prev <= 32'b0;
    end else begin
        // Fix: Ensure proper handling of 1 to 0 transitions
        // Detect when each bit in 'in' changes from 1 to 0 using previous state
        out <= out | (in_prev & ~in);
        // Update the previous state of 'in'
        in_prev <= in;
    end
end

endmodule
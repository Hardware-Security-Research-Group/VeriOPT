module TopModule (
    input clk,
    input reset,
    input [31:0] in,
    output [31:0] out
);

// Declare a 32-bit register to store the output
reg [31:0] out_reg;

// Declare a 32-bit register to store the previous state of 'in'
// Fix: Introduce 'in_prev' to store the previous state of the input
reg [31:0] in_prev;

// Step 3: Sequential Logic for Output Register
// Implement an always block triggered by the positive edge of the clk
always @(posedge clk) begin
    if (reset) begin
        // If reset is active high, set out_reg to 0 and reset previous input state
        out_reg <= 32'b0;
        in_prev <= 32'b0; // Fix: Reset 'in_prev' during reset
    end else begin
        // Update out_reg based on the change detection logic
        // Fix: Detect when each bit in 'in' changes from 1 to 0 using previous state
        out_reg <= out_reg | (in_prev & ~in);
        // Update the previous state of 'in'
        // Fix: Store current 'in' as 'in_prev' for the next cycle
        in_prev <= in;
    end
end

// Step 4: Output Assignment
// Assign the value of out_reg to the output 'out'
assign out = out_reg;

endmodule
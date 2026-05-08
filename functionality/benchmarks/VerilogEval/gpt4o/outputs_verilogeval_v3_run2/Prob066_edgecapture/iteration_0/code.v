module TopModule (
    input clk,
    input reset,
    input [31:0] in,
    output [31:0] out
);

// Declare a 32-bit register to store the output
reg [31:0] out_reg;

// Declare a 32-bit wire to detect changes from 1 to 0
wire [31:0] change_detected;

// Step 2: Change Detection Logic
// Detect when each bit in 'in' changes from 1 to 0
assign change_detected = ~in & (in << 1);

// Step 3: Sequential Logic for Output Register
// Implement an always block triggered by the positive edge of the clk
always @(posedge clk) begin
    if (reset) begin
        // If reset is active high, set out_reg to 0
        out_reg <= 32'b0;
    end else begin
        // Otherwise, update out_reg with the logical OR of its current value and change_detected
        out_reg <= out_reg | change_detected;
    end
end

// Step 4: Output Assignment
// Assign the value of out_reg to the output 'out'
assign out = out_reg;

endmodule
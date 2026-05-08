// Module Declaration: Declare the module right_shifter with input ports clk and d, and output port q.
module right_shifter(
    input clk,
    input d,
    output [7:0] q
);

// Register Declaration: Declare a register q of size 8 bits to store the shifted value.
reg [7:0] q;

// Initialization: Initialize the register q to 0 using an initial statement.
initial q = 8'd0;

// Right Shift Operation and Insert Input Bit: Perform a right shift operation on the register q by 1 bit and insert the new input bit d into the most significant position of the register q.
always @(posedge clk) begin
    // Right Shift Operation: Perform a right shift operation on the register q by 1 bit using the >> operator.
    // Insert Input Bit: Insert the new input bit d into the most significant position of the register q.
    q <= {d, q[7:1]}; // Shift the bits and insert the new input bit d at the same time.
end

endmodule
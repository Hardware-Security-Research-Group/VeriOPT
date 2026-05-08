module sipo_8bit(
    input clk,
    input rst,
    input sin,
    output [7:0] pout
);

// Step 1: Declare the module and parameters
// The module sipo_8bit is declared above with the specified input and output ports.

// Step 2: Initialize the Shift Register
// Declare an 8-bit register to hold the serially shifted data.
reg [7:0] shift_reg;

// Initialize the shift_reg to zero when the synchronous reset rst is asserted.
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Step 5: Implement Synchronous Reset
        // Reset shift_reg to zero when rst is asserted.
        shift_reg <= 8'b0;
    end else begin
        // Step 3: Implement the Shift Logic
        // On the rising edge of the clock clk and when rst is not asserted:
        // Shift the current data in shift_reg one bit to the left.
        // Load the serial input sin into the least significant bit (LSB) of shift_reg.
        shift_reg <= {shift_reg[6:0], sin};
    end
end

// Step 4: Assign Parallel Output
// Assign the contents of shift_reg to the parallel output pout.
assign pout = shift_reg;

endmodule
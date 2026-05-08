// Step 1: Declare the Module and Parameters
module sipo_8bit(
    input clk,
    input rst,
    input sin,
    output [7:0] pout
);

// Step 2: Implement the Shift Register
reg [7:0] shift_reg; // Declare an 8-bit register to store the serially shifted data
always @(posedge clk) begin
    // Step 3: Implement Synchronous Reset
    if (rst) begin
        // Reset the shift_reg to all zeros
        shift_reg <= 8'd0;
    end else begin
        // Implement the serial shift operation by shifting the shift_reg one bit to the left
        // and assigning the new bit to the least significant bit (LSB) of the register
        shift_reg <= {shift_reg[6:0], sin};
    end
end

// Step 4: Assign Parallel Output
// Assign the full 8-bit contents of the shift_reg to the pout[7:0] output
assign pout = shift_reg;

// Step 5: Finalize the Module
// Ensure that the module has exactly the specified ports (same names, same widths)
// and implements the required functionality: serial-to-parallel conversion with stable parallel outputs after shifting

endmodule
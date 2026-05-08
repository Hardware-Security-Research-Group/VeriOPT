module sipo_8bit(
    input clk,       // Clock input
    input rst,       // Synchronous reset (active high)
    input sin,       // Serial input
    output [7:0] pout // Parallel output
);

// Step 2: Register Declaration
// Declare an 8-bit register to hold the shifted data
reg [7:0] shift_reg;

// Step 3: Always Block for Shift Register Operation
// Create an always block sensitive to the positive edge of the clock
always @(posedge clk) begin
    // Substep 3a: Check for Synchronous Reset
    // If reset is active, clear the shift register
    if (rst) begin
        shift_reg <= 8'b0;
    end
    else begin
        // Substep 3b: Shift Operation
        // Shift the register left by 1 bit and assign the serial input to LSB
        shift_reg <= {shift_reg[6:0], sin};
    end
end

// Step 4: Assign Parallel Output
// Continuously assign the value of shift_reg to pout
assign pout = shift_reg;

endmodule
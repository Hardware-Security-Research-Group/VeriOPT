module sipo_8bit(
    input clk,       // Clock input
    input rst,       // Synchronous reset (active high)
    input sin,       // Serial input
    output [7:0] pout // Parallel output
);

// Step 3: Declare an 8-bit register to hold the current state of the shift register.
reg [7:0] shift_reg;

// Step 4: Always block sensitive to the positive edge of the clock signal.
always @(posedge clk) begin
    // Step 5: Check if the reset signal is active.
    if (rst) begin
        // If reset is active, clear the shift register.
        shift_reg <= 8'b0;
    end else begin
        // Step 6: Perform the shift operation if reset is not active.
        shift_reg <= {shift_reg[6:0], sin}; // Shift left and insert serial input at LSB.
    end
end

// Step 7: Continuous assignment to produce the parallel output.
assign pout = shift_reg;

endmodule
module siso_8bit(
    input clk,       // Clock input
    input rst,       // Synchronous reset (active high)
    input sin,       // Serial input
    output sout      // Serial output
);

// Step 2: Register Declaration
// Declare an 8-bit register to hold the current state of the shift register.
reg [7:0] shift_reg;

// Step 3: Synchronous Process
// Implement an always block that is sensitive to the rising edge of the clock.
always @(posedge clk) begin
    // Step 4: Synchronous Reset
    // Check if the synchronous reset is active.
    if (rst) begin
        // If reset is high, clear the shift register.
        shift_reg <= 8'b0;
    end
    else begin
        // Step 5: Data Shifting
        // Shift the contents of the shift register to the left by 1 bit.
        shift_reg <= {shift_reg[6:0], sin};
    end
end

// Step 6: Output Assignment
// Assign the most significant bit (MSB) of the shift register to the output sout.
assign sout = shift_reg[7];

endmodule
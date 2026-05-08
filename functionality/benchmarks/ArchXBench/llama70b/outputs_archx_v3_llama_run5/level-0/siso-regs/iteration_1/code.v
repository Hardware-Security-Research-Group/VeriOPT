module siso_8bit(
    input clk,
    input rst,
    input sin,
    output sout
);

// Step 1: Module declaration for 8-bit SISO shift register
// Parameter declaration for data width
parameter DATA_WIDTH = 8; // Define the width of the shift register

// Step 2: Initialize shift register on synchronous reset
// Declare an 8-bit shift register
reg [DATA_WIDTH-1:0] shift_reg; // Shift register to store the data

// Step 3: Update shift register on each clock cycle
// Handle serial input on each clock cycle
always @(posedge clk or posedge rst) begin
    // Step 3.1: Update shift register on each clock cycle
    if (rst) begin
        // Step 2.1: Initialize shift register to zero on synchronous reset
        // Reset the shift register to zero when the reset signal is active high
        // Fix: Changed rst from active low to active high
        shift_reg <= 8'd0;
    end else begin
        // Step 3.2: Handle serial input by shifting it into the shift register
        // Fix: Shift the serial input into the most significant bit of the shift register
        // and then shift the bits to the right
        // This is done by concatenating the serial input with the shift register
        // (excluding the most significant bit) to shift the bits to the right
        shift_reg <= {sin, shift_reg[DATA_WIDTH-1:1]};
    end
end

// Step 4: Generate serial output on each clock cycle
// Take the least significant bit (LSB) of the shift register as the serial output
// The shift direction is right (i.e., the serial input is shifted into the MSB)
// Fix: The output is taken from the least significant bit of the shift register
assign sout = shift_reg[0]; // Output the LSB of the shift register as the serial output

// Step 5: Handle synchronous reset to clear shift register
// Already handled in the always block above

endmodule
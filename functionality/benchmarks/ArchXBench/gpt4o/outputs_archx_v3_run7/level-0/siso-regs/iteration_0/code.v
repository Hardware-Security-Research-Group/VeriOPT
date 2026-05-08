`timescale 1ns/1ns

module siso_8bit(
    input clk,   // Clock input
    input rst,   // Synchronous reset (active high)
    input sin,   // Serial input
    output sout  // Serial output
);

    // Step 2: Internal Shift Register Declaration
    // Declare an 8-bit register to hold the current state of the shift register
    reg [7:0] shift_reg;

    // Step 3: Synchronous Logic for Shifting
    // Use an `always` block sensitive to the positive edge of the `clk` and synchronous `rst`
    always @(posedge clk) begin
        if (rst) begin
            // If `rst` is high, reset the `shift_reg` to 0
            shift_reg <= 8'b0;
        end else begin
            // Otherwise, shift the data in `shift_reg` left by one bit
            // and assign `sin` to the least significant bit (LSB)
            shift_reg <= {shift_reg[6:0], sin};
        end
    end

    // Step 4: Serial Output Assignment
    // Assign the most significant bit (MSB) of `shift_reg` to the `sout` output
    assign sout = shift_reg[7];

endmodule
module siso_8bit(
    input clk,      // Clock input
    input rst,      // Synchronous reset (active high)
    input sin,      // Serial input
    output sout     // Serial output
);

    // Step 2: Register Declaration
    reg [7:0] shift_reg; // 8-bit register to hold the shift register data

    // Step 3: Synchronous Logic Implementation
    always @(posedge clk) begin
        // Substep 3a: Check for the synchronous reset
        if (rst) begin
            // If reset is high, reset the shift_reg to 0
            shift_reg <= 8'b00000000;
        end else begin
            // Substep 3b: Update the shift register
            // Shift the contents of shift_reg to the left by one bit
            // Insert the serial input sin into the least significant bit (LSB)
            shift_reg <= {shift_reg[6:0], sin};
        end
    end

    // Step 4: Serial Output Assignment
    // Assign the most significant bit (MSB) of shift_reg to the serial output sout
    assign sout = shift_reg[7];

endmodule
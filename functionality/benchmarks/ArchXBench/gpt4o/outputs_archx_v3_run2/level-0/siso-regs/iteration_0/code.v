// Module: 8-bit Serial-In Serial-Out (SISO) Shift Register
// Description: This module implements an 8-bit SISO shift register with synchronous reset.

module siso_8bit(
    input clk,        // Clock input
    input rst,        // Synchronous reset (active high)
    input sin,        // Serial input
    output sout       // Serial output
);

    // Step 2: Register Declaration
    reg [7:0] shift_reg; // 8-bit register to hold the shift register's state

    // Step 3: Clock and Reset Handling
    always @(posedge clk) begin
        if (rst) begin
            // Reset Condition: Clear the shift register
            shift_reg <= 8'b0;
        end else begin
            // Step 4: Shifting Logic
            // Shift the register right by one bit position
            // Assign the serial input to the MSB of shift_reg
            shift_reg <= {sin, shift_reg[7:1]};
        end
    end

    // Step 5: Serial Output Assignment
    // Assign the LSB of shift_reg to sout
    assign sout = shift_reg[0];

endmodule
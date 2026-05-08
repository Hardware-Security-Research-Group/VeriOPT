// Step 1: Declare the module and its ports
module siso_8bit(
    input clk,
    input rst,
    input sin,
    output sout
);

// Step 2: Define the internal register
reg [7:0] shift_reg; // 8-bit internal register

// Step 3: Implement the synchronous reset logic
always @(posedge clk or posedge rst) begin
    // Implementation of Step 3: Reset the shift register on the rising edge of the clock or reset
    if (rst) begin
        // Reset the shift register to 0
        shift_reg <= 8'd0;
    end else begin
        // Implementation of Step 4: Shift the data in the shift register
        // Shift the data one bit to the right and add the new bit from the sin input
        // Fix: Ensure that the shift register is properly initialized after reset
        //       before shifting in the first bit
        if (~rst) begin
            // Shift the data one bit to the right and add the new bit from the sin input
            shift_reg <= {shift_reg[6:0], sin};
        end
    end
end

// Step 5: Output the serial bit
// Output the least significant bit (LSB) of the shift register
assign sout = shift_reg[0];

// Additional Fix: Ensure that the output is correctly synchronized with the clock
//                 This is already handled by the always block above

endmodule
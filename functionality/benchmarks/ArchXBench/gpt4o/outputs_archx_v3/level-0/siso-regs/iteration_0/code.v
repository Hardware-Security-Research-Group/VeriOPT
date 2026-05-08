// Step 1: Declare the module and its ports
module siso_8bit(
    input clk,  // Clock input
    input rst,  // Synchronous reset (active high)
    input sin,  // Serial input
    output sout  // Serial output
);

// Step 2: Define the internal shift register
reg [7:0] shift_reg;  // 8-bit internal shift register

// Step 3: Implement the synchronous reset
always @(posedge clk or posedge rst) begin
    // Step 3a: If reset is high, clear the shift register
    if (rst) begin
        shift_reg <= 8'd0;  // Clear the shift register to zero
    end else begin
        // Step 4: Implement the shift operation
        // Shift the data in the shift register one bit to the right
        shift_reg <= {sin, shift_reg[7:1]};  // Shift in new data from the left
    end
end

// Step 5: Implement the serial output
// Output the least significant bit (LSB) of the shift register
assign sout = shift_reg[0];  // Connect the LSB to the sout output

endmodule
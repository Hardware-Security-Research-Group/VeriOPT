// Step 1: Declare the module and its ports
module siso_8bit(
    input clk,
    input rst,
    input sin,
    output sout
);

// Step 2: Define the internal register
reg [7:0] shift_reg; // 8-bit internal register
reg prev_rst; // Previous value of the reset signal

// Initialize the previous reset value to 0 and shift register to 0
initial begin
    // Initialize the previous reset value to 0
    prev_rst = 1'b0;
    // Initialize the shift register to 0
    shift_reg = 8'd0;
end

// Step 3: Implement the synchronous reset logic
always @(posedge clk) begin
    // Store the previous value of the reset signal
    prev_rst <= rst;
    
    // Check if the reset signal is first asserted high
    if (rst && !prev_rst) begin
        // Reset the shift register to 0
        // Fix: Reset the shift register immediately when the reset signal is first asserted high
        shift_reg <= 8'd0;
    end else if (~rst && prev_rst) begin
        // Do nothing on the first clock cycle after reset
        // Fix: Wait for the first bit to be shifted into the shift register
    end else if (~rst) begin
        // Implementation of Step 4: Shift the data in the shift register
        // Shift the data one bit to the right and add the new bit from the sin input
        // Fix: Ensure that the shift register is properly initialized after reset
        //       before shifting in the first bit
        shift_reg <= {shift_reg[6:0], sin};
    end
end

// Step 5: Output the serial bit
// Output the least significant bit (LSB) of the shift register
assign sout = shift_reg[0];

endmodule
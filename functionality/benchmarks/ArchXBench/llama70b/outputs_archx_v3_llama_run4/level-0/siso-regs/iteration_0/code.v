module siso_8bit(
    input clk,
    input rst,
    input sin,
    output sout
);

// Implementation Step 1: Declare the module
// The module is declared above with the specified input and output ports.

// Implementation Step 2: Define the shift register
reg [7:0] shift_reg; // 8-bit shift register

// Implementation Step 3: Implement the serial shift logic
always @(posedge clk or posedge rst) begin
    // Implementation Step 5: Add synchronous reset support
    if (rst) begin
        // Clear the register if the reset signal is high
        shift_reg <= 8'd0;
    end else begin
        // Shift the data serially by moving each bit to the next position
        // and adding the new input bit at the serial input position (MSB)
        shift_reg <= {shift_reg[6:0], sin};
    end
end

// Implementation Step 4: Implement the output logic
// Output the serial bit (LSB) of the shift register
assign sout = shift_reg[0];

endmodule
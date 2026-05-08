module siso_8bit(
    input clk,
    input rst,
    input sin,
    output sout
);

// Step 1: Module declaration for 8-bit SISO shift register
// Parameter declaration for data width
parameter DATA_WIDTH = 8;

// Step 2: Initialize shift register on synchronous reset
// Declare an 8-bit shift register
reg [DATA_WIDTH-1:0] shift_reg;

// Step 3: Update shift register on each clock cycle
// Handle serial input on each clock cycle
always @(posedge clk or posedge rst) begin
    // Step 3.1: Update shift register on each clock cycle
    if (rst) begin
        // Step 2.1: Initialize shift register to zero on synchronous reset
        shift_reg <= 8'd0;
    end else begin
        // Step 3.2: Handle serial input by shifting it into the shift register
        shift_reg <= {shift_reg[DATA_WIDTH-2:0], sin};
    end
end

// Step 4: Generate serial output on each clock cycle
// Take the least significant bit (LSB) of the shift register as the serial output
assign sout = shift_reg[0];

// Step 5: Handle synchronous reset to clear shift register
// Already handled in the always block above

endmodule
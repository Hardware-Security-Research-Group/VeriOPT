module siso_8bit(
    input clk,   // Clock input
    input rst,   // Synchronous reset (active high)
    input sin,   // Serial input
    output sout  // Serial output
);

    // Step 2: Register Declaration
    // Declare an 8-bit register to store the current state of the shift register.
    reg [7:0] shift_reg;

    // Step 3: Always Block for Synchronous Operations
    // This block is triggered on the rising edge of the clock.
    always @(posedge clk) begin
        // Step 4: Synchronous Reset Logic
        // Check if the reset is active. If active, clear the shift register.
        if (rst) begin
            shift_reg <= 8'b0;  // Reset the shift register to 0
        end else begin
            // Step 5: Shift Operation
            // Shift the contents of the shift register to the left by one bit.
            shift_reg <= {shift_reg[6:0], sin};  // Shift left and input sin to LSB
        end
    end

    // Step 6: Output Assignment
    // Assign the most significant bit (MSB) of the shift register to the output sout.
    assign sout = shift_reg[7];

endmodule
module siso_8bit(
    input clk,   // Clock input
    input rst,   // Synchronous reset (active high)
    input sin,   // Serial input
    output sout  // Serial output
);

    // Step 2: Register Declaration
    // Register to hold the 8-bit state of the shift register
    reg [7:0] shift_reg;

    // Step 3: Synchronous Logic
    // Always block triggered on the positive edge of the clock
    always @(posedge clk) begin
        // Step 4: Synchronous Reset
        if (rst) begin
            // Clear the shift register to all zeros on reset
            shift_reg <= 8'b0;
        end else begin
            // Step 5: Shift Operation
            // Shift the register left by one position and input the new bit at LSB
            shift_reg <= {shift_reg[6:0], sin};
        end
    end

    // Step 6: Serial Output
    // Assign the MSB of the shift register to the serial output
    assign sout = shift_reg[7];

endmodule
// Module Declaration
module siso_8bit(
    input clk,    // Clock input
    input rst,    // Synchronous reset (active high)
    input sin,    // Serial input
    output sout   // Serial output
);

    // Step 2: Internal Register Declaration
    // Declare an 8-bit register to store the shift register state
    reg [7:0] shift_reg;

    // Step 3: Synchronous Reset and Data Shifting Logic
    // Always block triggered on the rising edge of the clock
    always @(posedge clk) begin
        // Check for synchronous reset
        if (rst) begin
            // If reset is high, clear the shift register
            shift_reg <= 8'b0;
        end else begin
            // If reset is low, shift data
            // Shift the register to the left and input the new serial data
            shift_reg <= {shift_reg[6:0], sin};
        end
    end

    // Step 4: Serial Output Assignment
    // Assign the MSB of the shift register to the output sout
    assign sout = shift_reg[7];

endmodule
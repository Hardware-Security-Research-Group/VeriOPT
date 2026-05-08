module sipo_8bit(
    input clk,          // Clock input
    input rst,          // Synchronous reset (active high)
    input sin,          // Serial input
    output [7:0] pout   // Parallel output
);

    // Step 2: Register Declaration
    // Declare an 8-bit register to hold the shifted data
    reg [7:0] shift_reg;

    // Step 3: Always Block for Synchronous Logic
    // Triggered on the positive edge of the clock or synchronous reset
    always @(posedge clk or posedge rst) begin
        // Step 4: Synchronous Reset Logic
        if (rst) begin
            // If reset is active, clear the shift register
            shift_reg <= 8'b0;
        end else begin
            // Step 5: Shift Operation
            // Shift the register to the left and input the serial bit at LSB
            shift_reg <= {shift_reg[6:0], sin};
        end
    end

    // Step 6: Output Assignment
    // Assign the shift register contents to the parallel output
    assign pout = shift_reg;

endmodule
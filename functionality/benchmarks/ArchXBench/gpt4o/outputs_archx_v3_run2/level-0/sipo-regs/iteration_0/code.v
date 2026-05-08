module sipo_8bit(
    input clk,   // Clock input
    input rst,   // Synchronous reset (active high)
    input sin,   // Serial input
    output [7:0] pout // Parallel output
);

    // Step 2: Register Declaration
    // Declare an 8-bit register to store the shifted data
    reg [7:0] shift_reg;

    // Step 3: Always Block for Shift Operation
    // This block triggers on the positive edge of the clock
    always @(posedge clk) begin
        if (rst) begin
            // Synchronous reset
            // When rst is high, reset the shift register to 0
            shift_reg <= 8'b0;
        end else begin
            // Shift operation
            // Shift the register left by one bit and input the serial bit into the least significant bit
            shift_reg <= {shift_reg[6:0], sin};
        end
    end

    // Step 4: Parallel Output Assignment
    // Assign the register value to the parallel output
    assign pout = shift_reg;

endmodule
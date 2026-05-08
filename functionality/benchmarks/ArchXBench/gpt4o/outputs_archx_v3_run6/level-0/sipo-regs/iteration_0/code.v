module sipo_8bit(
    input clk,        // Clock input
    input rst,        // Synchronous reset (active high)
    input sin,        // Serial input
    output [7:0] pout // Parallel output
);

    // Step 2: Register Declaration
    reg [7:0] shift_reg; // 8-bit shift register to store and shift data

    // Step 3: Synchronous Process
    always @(posedge clk) begin
        // Step 4: Synchronous Reset
        if (rst) begin
            // If reset is active, clear the shift register
            shift_reg <= 8'b0;
        end else begin
            // Step 5: Serial-In Shift Operation
            // Shift the register to the left and insert the serial input
            shift_reg <= {shift_reg[6:0], sin};
        end
    end

    // Step 6: Parallel Output Assignment
    // Assign the value of the shift register to the parallel output
    assign pout = shift_reg;

endmodule
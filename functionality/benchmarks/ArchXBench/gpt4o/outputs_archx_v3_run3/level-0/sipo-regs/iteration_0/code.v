module sipo_8bit(
    input clk,         // Clock input
    input rst,         // Synchronous reset (active high)
    input sin,         // Serial input
    output [7:0] pout  // Parallel output
);

    // Step 2: Register Declaration
    reg [7:0] shift_reg;  // An 8-bit register to store the shifted data

    // Step 3: Synchronous Logic
    always @(posedge clk) begin
        // Step 4: Reset Logic
        if (rst) begin
            // When reset is active, clear the shift register
            shift_reg <= 8'b0;
        end
        else begin
            // Step 5: Shift Logic
            // Shift the register left and insert the serial input
            shift_reg <= {shift_reg[6:0], sin};
        end
    end

    // Step 6: Output Assignment
    // Assign the shift register value to the parallel output
    assign pout = shift_reg;

endmodule
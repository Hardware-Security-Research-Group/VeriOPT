// Module Declaration (Implementation Step 1)
module piso_8bit(
    input clk,         // Clock input
    input rst,         // Synchronous reset (active high)
    input load,        // Load enable signal (active high)
    input [7:0] pin,   // Parallel input
    output sout        // Serial output
);

// Register Declaration (Implementation Step 2)
reg [7:0] shift_reg;  // 8-bit register to store the parallel input data

// Load Logic (Implementation Step 3)
// Implement the load logic to load parallel data into the shift register when the `load` signal is active
always @(posedge clk) begin
    // Implementation Step 5.1: Implement the synchronous reset logic to clear the shift register when the `rst` signal is active
    if (rst) begin
        // Reset the shift register to its initial value (8'b0)
        shift_reg <= 8'b0;
    end
    // Implementation Step 3.1: Load parallel data into the shift register when the `load` signal is active
    else if (load) begin
        // Load the parallel input data into the shift register
        shift_reg <= pin;
    end
    // Implementation Step 4.1: Shift out data serially on subsequent clock cycles
    else begin
        // Shift the data in the shift register one bit to the right
        shift_reg <= {shift_reg[6:0], 1'b0};
    end
end

// Serial Output (Implementation Step 6)
// Assign the most significant bit (MSB) of the shift register to the `sout` output
assign sout = shift_reg[7];

endmodule
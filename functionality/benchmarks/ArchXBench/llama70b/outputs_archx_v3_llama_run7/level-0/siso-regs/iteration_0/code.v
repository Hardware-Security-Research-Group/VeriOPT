// Implementation Step 1: Module Declaration
module siso_8bit(
    input clk, // Clock input
    input rst, // Synchronous reset (active high)
    input sin, // Serial input
    output sout // Serial output
);

// Implementation Step 2: Register Declaration
reg [7:0] shift_reg; // 8-bit register to store the shifted data

// Implementation Step 3: Reset Logic
always @(posedge clk) begin
    // Implementation Step 3.1: Synchronous reset logic
    if (rst) begin
        // Implementation Step 3.2: Clear the shift_reg when rst is high
        shift_reg <= 8'd0;
    end else begin
        // Implementation Step 4: Shift Logic
        // Implementation Step 4.1: Serial-in serial-out shift logic
        shift_reg <= {shift_reg[6:0], sin}; // Shift in the new data bit
    end
end

// Implementation Step 5: Output Logic
// Implementation Step 5.1: Output the serial bit (LSB) of the shifted data
assign sout = shift_reg[7]; // Output the MSB of the shifted data

endmodule
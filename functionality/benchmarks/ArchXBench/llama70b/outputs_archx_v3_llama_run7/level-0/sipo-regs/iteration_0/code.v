// Step 1: Declare the module and its ports
module sipo_8bit(
    input clk, // Clock input
    input rst, // Synchronous reset (active high)
    input sin, // Serial input
    output [7:0] pout // Parallel output
);

// Step 2: Define the internal registers
reg [7:0] shift_reg; // 8-bit register to store the serially shifted data

// Step 3: Implement the synchronous reset logic
always @(posedge clk or posedge rst) begin
    // Step 3a: Reset the shift register when the reset signal is high
    if (rst) begin
        shift_reg <= 8'd0; // Clear the shift register to zero
    end else begin
        // Step 4: Implement the serial-in parallel-out shift logic
        shift_reg <= {shift_reg[6:0], sin}; // Shift the register one bit to the left and add the new bit
    end
end

// Step 5: Assign the parallel output
// Step 5a: Assign the value of the shift register to the parallel output
assign pout = shift_reg; // Output the full 8-bit register contents in parallel

endmodule
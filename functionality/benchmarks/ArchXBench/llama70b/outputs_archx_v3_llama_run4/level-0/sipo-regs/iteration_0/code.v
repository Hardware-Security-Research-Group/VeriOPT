// Step 1: Define the module and its parameters
module sipo_8bit(
    input clk, // Clock input
    input rst, // Synchronous reset (active high)
    input sin, // Serial input
    output [7:0] pout // Parallel output
);

// Step 2: Design the shift register
reg [7:0] shift_reg; // 8-bit register to store the shifted data

// Step 3: Implement the serial input and shifting logic
always @(posedge clk) begin
    // Step 5: Implement the synchronous reset logic
    if (rst) begin
        // Clear the register when rst is high
        shift_reg <= 8'd0;
    end
    else begin
        // Shift the data from the most significant bit (MSB) to the least significant bit (LSB) of the register
        shift_reg <= {shift_reg[6:0], sin};
    end
end

// Step 4: Implement the parallel output logic
// Output the full 8-bit register contents in parallel on the pout[7:0] output
assign pout = shift_reg;

endmodule
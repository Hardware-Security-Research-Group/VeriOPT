// Step 1: Module Declaration
module sipo_8bit(
    input clk,  // Clock input
    input rst,  // Synchronous reset (active high)
    input sin,  // Serial input
    output [7:0] pout  // Parallel output
);

// Step 2: Register Declaration
reg [7:0] shift_reg;  // 8-bit register to store the serially shifted data

// Step 3: Reset Logic
// Implement synchronous reset logic to clear the shift_reg when rst is high
always @(posedge clk or posedge rst) begin
    // Step 3a: Reset condition
    if (rst) begin
        shift_reg <= 8'd0;  // Clear the shift register on reset
    end else begin
        // Step 4: Shift Logic
        // On the rising edge of clk, shift the data in shift_reg one bit to the left
        // Insert the new serial input sin into the least significant bit of shift_reg
        shift_reg <= {shift_reg[6:0], sin};  // Shift the data and insert the new input
    end
end

// Step 5: Parallel Output
// Assign the contents of shift_reg to the parallel output pout[7:0]
assign pout = shift_reg;  // Assign the shifted data to the parallel output

endmodule
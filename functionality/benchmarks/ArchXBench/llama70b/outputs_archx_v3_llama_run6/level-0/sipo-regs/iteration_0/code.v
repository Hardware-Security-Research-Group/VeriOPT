module sipo_8bit(
    input clk,
    input rst,
    input sin,
    output [7:0] pout
);

// Step 1: Declare the internal register to store the serially shifted data
reg [7:0] shift_reg;

// Step 2: Implement the synchronous reset
always @(posedge clk or posedge rst) begin
    // Step 3: On the rising edge of rst, reset the shift_reg to all zeros
    if (rst) begin
        shift_reg <= 8'd0; // Reset the shift register
    end else begin
        // Step 4: On the rising edge of clk, shift the data in shift_reg one bit to the left (MSB to LSB)
        // and load the new serial input sin into the LSB of shift_reg
        shift_reg <= {shift_reg[6:0], sin}; // Shift the data and load the new input
    end
end

// Step 5: Assign the parallel output
assign pout = shift_reg; // Assign the contents of shift_reg to the parallel output

endmodule
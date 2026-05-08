module siso_8bit(
    input clk,
    input rst,
    input sin,
    output sout
);

// Step 2: Declare the internal registers and wires
reg [7:0] shift_reg; // 8-bit register to store the shifted data

// Step 3: Implement the synchronous reset logic
always @(posedge clk or posedge rst) begin
    // Implementation Step 3: If the reset is active (rst == 1), clear the shift register
    if (rst) begin
        shift_reg <= 8'd0; // clear the shift register
    end
    // Step 4: Implement the shift register logic
    else begin
        // Implementation Step 4: If the reset is not active (rst == 0), shift the data in the shift register
        shift_reg <= {shift_reg[6:0], sin}; // shift the data in the shift register
    end
end

// Step 5: Implement the serial output logic
// Implementation Step 5: Assign the serial output (sout) to the MSB of the shift register
// FIX: Changed sout to be assigned to the MSB of the shift register
assign sout = shift_reg[7]; // assign the serial output to the MSB of the shift register

endmodule
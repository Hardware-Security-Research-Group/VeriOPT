module piso_8bit(
    input clk,
    input rst_n, // Active-low reset signal
    input load,
    input [7:0] pin,
    output sout
);

// Step 2: Define the internal registers and wires
// Implementation Step 2: Define the internal registers and wires
reg [7:0] shift_reg; // 8-bit register to store the parallel input data

// Step 3: Implement the parallel data loading
// Implementation Step 3: Load parallel input data into the shift register when 'load' is active
always @(posedge clk or negedge rst_n) begin
    // Step 5: Handle the synchronous reset
    // Implementation Step 5: Reset the shift register when the synchronous reset is active
    if (~rst_n) begin
        shift_reg <= 8'd0; // Reset the shift register
    end else if (load) begin
        // Load parallel input data into the shift register
        shift_reg <= pin;
    end else begin
        // Step 4: Implement the serial data shifting
        // Implementation Step 4: Shift the data in the shift register one bit to the right on each clock cycle
        shift_reg <= {shift_reg[6:0], 1'b0};
    end
end

// Step 6: Assign the output
// Implementation Step 6: Assign the output
// Connect the LSB of the shift register to the 'sout' output
assign sout = shift_reg[0];

endmodule
// Step 1: Declare the module and its ports
module piso_8bit(
    input clk,
    input rst,
    input load,
    input [7:0] pin,
    output sout
);

// Step 2: Define the internal registers and signals
reg [7:0] shift_reg; // 8-bit register to store the parallel data and shift it out serially

// Step 3: Implement the load functionality
// Step 4: Implement the shift functionality
// Step 5: Implement the synchronous reset functionality
always @(posedge clk) begin
    // Check if the rst signal is active
    if (rst) begin
        // Step 5: Implement the synchronous reset functionality
        // Clear the shift_reg register to zero
        shift_reg <= 8'b0;
    end else if (load) begin
        // Step 3: Implement the load functionality
        // Load the parallel data pin[7:0] into the shift_reg register
        shift_reg <= pin;
    end else begin
        // Step 4: Implement the shift functionality
        // Shift the data in the shift_reg register one bit to the right
        shift_reg <= {shift_reg[6:0], 1'b0};
    end
end

// Step 6: Assign the output signal
// Assign the sout output signal to the MSB of the shift_reg register
assign sout = shift_reg[7];

endmodule
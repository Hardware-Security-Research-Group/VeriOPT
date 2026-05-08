module piso_8bit(
    input clk,
    input rst,
    input load,
    input [7:0] pin,
    output sout
);

// Step 1: Declare the module and its ports (already done in the module declaration)

// Step 2: Define the internal registers and signals
reg [7:0] shift_reg; // Internal register to store the parallel data and shift it out serially
wire shift_out; // Signal to represent the serial output of the shift register

// Step 3: Implement the load logic
// Load the parallel data into the shift register when 'load' is active
// Step 4: Implement the shift logic
// Shift the data in the shift register to the right on each clock cycle when 'load' is inactive
// Step 5: Implement the synchronous reset logic
// Reset the shift register to zero when 'rst' is active
always @(posedge clk or posedge rst) begin
    // Step 5: Implement the synchronous reset logic
    if (rst) begin
        shift_reg <= 8'd0; // Reset the shift register to zero
    end else if (load) begin
        // Step 3: Implement the load logic
        shift_reg <= pin; // Load the parallel data into the shift register
    end else begin
        // Step 4: Implement the shift logic
        shift_reg <= {shift_reg[6:0], 1'd0}; // Shift the data in the shift register to the right
    end
end

// Step 6: Assign the serial output
// Assign the most significant bit of the shift register to the serial output
assign sout = shift_reg[7]; // Assign the serial output

// Step 7: Combine the logic (already done in the always block)

endmodule
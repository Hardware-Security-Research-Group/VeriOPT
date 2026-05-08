module piso_8bit(
    input clk,
    input rst,
    input load,
    input [7:0] pin,
    output sout
);

// Step 1: Define the module and its parameters
// The module name is piso_8bit with the specified input and output ports.

// Step 2: Declare the internal registers
reg [7:0] shift_reg; // Internal register to store the loaded parallel data

// Step 3: Implement the load logic
// When the load signal is active, load the parallel input data into the shift_reg
// Use a synchronous reset (rst) to clear the shift_reg when active
always @(posedge clk) begin
    // Step 5: Handle the synchronous reset
    if (rst) begin // Synchronous reset is active
        // Step 3: Implement the load logic
        // Clear the shift_reg
        shift_reg <= 8'd0; // Reset shift_reg to zero
    end else if (load) begin // Load signal is active
        // Load the parallel input data into the shift_reg
        shift_reg <= pin; // Load pin into shift_reg
    end else begin // Load signal is inactive
        // Step 4: Implement the shift logic
        // Shift the data in the shift_reg one bit to the right
        // Fix: Ensure that the MSB of the input data is the first bit to be output
        shift_reg <= {shift_reg[6:0], 1'b0}; // Shift shift_reg one bit to the right
    end
end

// Step 6: Assign the serial output
// Assign the MSB of the shift_reg to the serial output (sout)
// Fix: Change the assignment to use the MSB of shift_reg
assign sout = shift_reg[7]; // Assign the MSB of shift_reg to sout (Fix: Use MSB instead of LSB)

endmodule
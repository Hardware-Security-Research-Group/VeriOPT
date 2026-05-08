// Define the module piso_8bit with the specified inputs and outputs
module piso_8bit(
    input clk,
    input rst,
    input load,
    input [7:0] pin,
    output sout
);

// Step 1: Reset and Load Logic
// Create a register to store the loaded parallel data
reg [7:0] shift_reg;

// Initialize shift_reg to 0
// FIX: Initialize shift_reg to 0 to prevent unknown values (x) from propagating to the output
initial begin
    shift_reg = 8'd0;
end

// Step 2: Clock and Reset Sensitivity
// Always block to handle the reset and load logic, sensitive to the rising edge of the clock signal and the synchronous reset signal
always @(posedge clk or posedge rst) begin
    // Step 1a: Reset Logic
    // Check if the reset signal is high
    if (rst) begin
        // Clear the shift register on reset
        shift_reg <= 8'd0;
    end else if (load) begin
        // Step 1b: Load Logic
        // Load the parallel input data into the shift register
        shift_reg <= pin;
    end else begin
        // Step 1c: Shift Logic
        // Shift the data in the shift register one bit to the right
        // FIX: Use a for loop to shift the bits one by one
        for (int i = 7; i > 0; i--) begin
            // Shift each bit to the right
            shift_reg[i] <= shift_reg[i-1];
        end
        // FIX: Set the least significant bit (LSB) to 0 after shifting
        shift_reg[0] <= 1'b0;
    end
end

// Step 4: Serial Output Logic
// Assign the MSB of the shift register to the serial output signal
assign sout = shift_reg[7];

endmodule
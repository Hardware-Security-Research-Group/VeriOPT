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
reg [7:0] temp_reg; // Temporary register to store the shifted data

// Initialize temp_reg to 0
// FIX: Initialize temp_reg to 0 to prevent unknown values (x) from propagating to the output
initial begin
    temp_reg = 8'd0;
end

// Step 2: Clock and Reset Sensitivity
// Always block to handle the reset and load logic, sensitive to the rising edge of the clock signal and the synchronous reset signal
always @(posedge clk or posedge rst) begin
    // Step 1a: Reset Logic
    // Check if the reset signal is high
    if (rst) begin
        // Clear the shift register on reset
        shift_reg <= 8'd0;
        // FIX: Clear temp_reg on reset to prevent unknown values (x) from propagating to the output
        temp_reg <= 8'd0;
    end else if (load) begin
        // Step 1b: Load Logic
        // Load the parallel input data into the shift register
        shift_reg <= pin;
        // FIX: Update temp_reg to be equal to shift_reg when load signal is high
        // This ensures that temp_reg is properly initialized after loading the data
        temp_reg <= pin;
    end else begin
        // Step 1c: Shift Logic
        // Shift the data in the shift register one bit to the right
        // Step 3: Use a temporary register to store the shifted data
        temp_reg <= {shift_reg[6:0], 1'b0};
        shift_reg <= temp_reg;
    end
end

// Step 4: Serial Output Logic
// Assign the MSB of the shift register to the serial output signal
assign sout = shift_reg[7];

endmodule
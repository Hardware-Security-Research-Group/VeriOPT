module piso_8bit(
    input clk,
    input rst,
    input load,
    input [7:0] pin,
    output sout
);

// Step 2: Define the internal registers and wires
reg [7:0] reg_data; // Register to store the parallel input data

// Step 3: Implement the parallel load logic
always @(posedge clk) begin
    // Step 3: Check if the rst signal is active high
    if (rst) begin
        // Clear the reg_data register to zero
        reg_data <= 8'd0;
    end else if (load) begin
        // Load the parallel input data into the reg_data register
        // Fix: Load the data when load signal is high
        reg_data <= pin;
    end else begin
        // Shift the data in the reg_data register one bit to the right
        // Fix: Shift the data when load signal is low
        reg_data <= {reg_data[6:0], 1'b0};
    end
end

// Step 6: Assign the serial output
// Fix: Assign the MSB of reg_data to the sout output
assign sout = reg_data[7]; // Assign the MSB of reg_data to the sout output

endmodule
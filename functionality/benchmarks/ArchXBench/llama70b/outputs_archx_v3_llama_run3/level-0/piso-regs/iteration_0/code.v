module piso_8bit(
    input clk,
    input rst,
    input load,
    input [7:0] pin,
    output sout
);

// Step 2: Define the internal registers and wires
reg [7:0] reg_data; // Register to store the parallel input data
reg [7:0] temp_data; // Temporary register to store the shifted data
wire sout_temp; // Wire to hold the serial output value

// Step 3: Implement the parallel load logic
always @(posedge clk) begin
    // Step 3: Check if the load signal is active high
    if (load) begin
        // Load the parallel input data into the reg_data register
        reg_data <= pin;
    end
end

// Step 4: Implement the serial shift logic
always @(posedge clk) begin
    // Step 4: Check if the rst signal is active high
    if (rst) begin
        // Clear the reg_data register to zero
        reg_data <= 8'd0;
    end else if (!load) begin
        // Shift the data in the reg_data register one bit to the right
        temp_data <= reg_data;
        reg_data <= {temp_data[6:0], 1'b0};
    end
end

// Step 5: Implement the synchronous reset logic
always @(posedge clk) begin
    // Step 5: Check if the rst signal is active high
    if (rst) begin
        // Clear the reg_data register to zero
        reg_data <= 8'd0;
    end
end

// Step 6: Assign the serial output
assign sout = reg_data[7]; // Assign the MSB of reg_data to the sout output

endmodule
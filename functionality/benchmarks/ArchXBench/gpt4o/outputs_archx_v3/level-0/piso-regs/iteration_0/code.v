module piso_8bit(
    input clk,
    input rst,
    input load,
    input [7:0] pin,
    output sout
);

// Step 2: Register Declaration
reg [7:0] shift_reg;

// Step 3: Load Logic
// Implement the load logic to load the parallel input data into the shift_reg when the load signal is active (high)
always @(posedge clk) begin
    // Step 5: Synchronous Reset
    // Implement the synchronous reset logic to clear the shift_reg when the rst signal is active (high)
    if (rst) begin
        shift_reg <= 8'd0;
    end else if (load) begin
        // Load the parallel input data into the shift_reg
        shift_reg <= pin;
    end else begin
        // Step 4: Shift Logic
        // Implement the shift logic to shift out the data serially from the shift_reg on subsequent clock cycles
        shift_reg <= {shift_reg[6:0], 1'b0};
    end
end

// Step 6: Output Logic
// Implement the output logic to drive the sout signal with the serial output from the shift_reg
assign sout = shift_reg[7];

endmodule
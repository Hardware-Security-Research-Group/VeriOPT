module sipo_8bit(
    input clk,
    input rst,
    input sin,
    output [7:0] pout
);
    // Step 2: Define the internal register
    reg [7:0] shift_reg; // internal register

    // Step 3: Implement the synchronous reset logic
    always @(posedge clk or posedge rst) begin
        // Step 3: Synchronous reset logic
        if (rst) begin
            // Reset the internal register on rising edge of reset signal
            shift_reg <= 8'd0; // clear register on reset
        end else begin
            // Step 4: Implement the serial-to-parallel shift logic
            // Shift the data in the internal register one bit to the left
            // Insert the new serial input at the least significant bit (LSB) of the register
            shift_reg <= {shift_reg[6:0], sin}; // shift left and insert new input
        end
    end

    // Step 5: Implement the parallel output logic
    // Assign the contents of the internal register to the parallel output
    assign pout = shift_reg; // assign register contents to parallel output

endmodule
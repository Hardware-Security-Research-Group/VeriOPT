module siso_8bit(
    input clk,       // Clock input
    input rst,       // Synchronous reset (active high)
    input sin,       // Serial input
    output sout      // Serial output
);

    // Step 2: Define Internal Registers
    reg [7:0] shift_reg; // 8-bit register to hold the shift register data

    // Step 3: Synchronous Logic for Shift Operation
    always @(posedge clk) begin
        if (rst) begin
            // Step 3a: Handle Synchronous Reset
            // If reset is high, clear the shift register
            shift_reg <= 8'b0;
        end else begin
            // Step 3b: Perform Shift Operation
            // Shift left by one position and input sin into LSB
            shift_reg <= {shift_reg[6:0], sin};
        end
    end

    // Step 4: Assign Serial Output
    // Assign the MSB of the shift register to the output
    assign sout = shift_reg[7];

endmodule
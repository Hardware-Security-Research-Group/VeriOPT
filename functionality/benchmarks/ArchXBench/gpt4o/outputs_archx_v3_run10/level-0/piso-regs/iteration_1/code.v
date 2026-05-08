module piso_8bit(
    input clk,          // Clock input
    input rst,          // Synchronous reset (active high)
    input load,         // Load enable signal (active high)
    input [7:0] pin,    // Parallel input
    output sout         // Serial output
);

    // Register and Wire Declaration
    reg [7:0] shift_reg;  // 8-bit register to hold the shift register data
    wire temp_sout;       // Temporary wire to hold the serial output

    // Synchronous Reset and Load Logic
    always @(posedge clk) begin
        if (rst) begin
            // If reset is active, clear the shift register
            shift_reg <= 8'b0;
        end
        else if (load) begin
            // If load is active, load the parallel input into the shift register
            shift_reg <= pin;
        end
        else begin
            // **Fix: Shift Logic - Shift the register contents to the left**
            // The MSB is shifted out first, aligning with the expected behavior
            shift_reg <= {shift_reg[6:0], 1'b0};
        end
    end

    // **Fix: Output Assignment - Assign the MSB of the shift register to the serial output**
    // This ensures the correct bit is output serially
    assign temp_sout = shift_reg[7];
    assign sout = temp_sout;

endmodule
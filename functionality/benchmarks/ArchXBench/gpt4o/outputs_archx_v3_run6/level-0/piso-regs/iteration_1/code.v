module piso_8bit(
    input clk,         // Clock input
    input rst,         // Synchronous reset (active high)
    input load,        // Load enable signal (active high)
    input [7:0] pin,   // Parallel input
    output sout        // Serial output
);

    // Register Declaration
    reg [7:0] shift_reg;  // 8-bit shift register to hold data
    reg sout_reg;         // 1-bit register for serial output

    // Reset, Load, and Shift Logic
    always @(posedge clk) begin
        if (rst) begin
            // Step 3: Reset Logic
            // When reset is active, clear the shift register
            shift_reg <= 8'b0;
        end else if (load) begin
            // Step 4: Load Logic
            // When load is active, load parallel data into the shift register
            shift_reg <= pin;
        end else begin
            // Step 5: Shift Logic (Fix Applied)
            // Shift data to the left to output MSB first
            shift_reg <= {shift_reg[6:0], 1'b0};
        end
    end

    // Output Assignment
    always @(posedge clk) begin
        // Step 6: Output Assignment (Fix Applied)
        // Assign the MSB of the shift register to the serial output
        sout_reg <= shift_reg[7];
    end

    assign sout = sout_reg;

endmodule
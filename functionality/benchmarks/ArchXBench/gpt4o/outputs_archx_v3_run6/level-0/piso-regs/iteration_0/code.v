module piso_8bit(
    input clk,         // Clock input
    input rst,         // Synchronous reset (active high)
    input load,        // Load enable signal (active high)
    input [7:0] pin,   // Parallel input
    output sout        // Serial output
);

    // Step 2: Register Declaration
    reg [7:0] shift_reg;  // 8-bit shift register to hold data
    reg sout_reg;         // 1-bit register for serial output

    // Step 3, 4, 5: Reset, Load, and Shift Logic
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
            // Step 5: Shift Logic
            // Shift data to the right
            shift_reg <= {1'b0, shift_reg[7:1]};
        end
    end

    // Step 6: Output Assignment
    always @(posedge clk) begin
        // Assign the LSB of the shift register to the serial output
        sout_reg <= shift_reg[0];
    end

    assign sout = sout_reg;

endmodule
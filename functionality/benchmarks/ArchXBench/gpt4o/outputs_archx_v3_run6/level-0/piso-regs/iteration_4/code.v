module piso_8bit(
    input clk,         // Clock input
    input rst,         // Synchronous reset (active high)
    input load,        // Load enable signal (active high)
    input [7:0] pin,   // Parallel input
    output reg sout    // Serial output
);

    // Register Declaration
    reg [7:0] shift_reg;  // 8-bit shift register to hold data

    // Reset, Load, and Shift Logic
    always @(posedge clk) begin
        if (rst) begin
            // Reset Logic
            // When reset is active, clear the shift register and sout
            shift_reg <= 8'b0;
            sout <= 0; // Ensure sout is also reset
        end else if (load) begin
            // Load Logic
            // When load is active, load parallel data into the shift register
            shift_reg <= pin;
        end else begin
            // Output Assignment (Fix Applied)
            // Assign the MSB of the shift register to the serial output
            sout <= shift_reg[7];
            // Shift Logic (Fix Applied)
            // Shift data to the left
            shift_reg <= {shift_reg[6:0], 1'b0};
        end
    end

endmodule
module piso_8bit(
    input clk,        // Clock input
    input rst,        // Synchronous reset (active high)
    input load,       // Load enable signal (active high)
    input [7:0] pin,  // Parallel input
    output reg sout   // Serial output
);

// Step 2: Register Declaration
// Declare an 8-bit register to hold data to be loaded and shifted
reg [7:0] shift_reg;

// Step 3: Always Block for Synchronous Operation
// Triggered on the rising edge of the clock
always @(posedge clk) begin
    // Step 4: Synchronous Reset Logic
    if (rst) begin
        shift_reg <= 8'b0;  // Clear shift register on reset
    end else begin
        // Step 5: Load and Shift Logic
        if (load) begin
            shift_reg <= pin;  // Load parallel data into shift register
        end else begin
            // Fix: Shift left by 1 bit to enable MSB-first shifting
            shift_reg <= {shift_reg[6:0], 1'b0};  // Shift left by 1 bit
        end
    end
end

// Step 6: Serial Output Logic
// Fix: Assign the most significant bit of the shift register to the serial output
always @(*) begin
    sout = shift_reg[7];  // Output the MSB
end

endmodule
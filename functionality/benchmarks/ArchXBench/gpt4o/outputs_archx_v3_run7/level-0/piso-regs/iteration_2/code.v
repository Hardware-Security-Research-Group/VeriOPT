module piso_8bit(
    input clk,           // Clock input
    input rst,           // Synchronous reset (active high)
    input load,          // Load enable signal (active high)
    input [7:0] pin,     // Parallel input
    output reg sout      // Serial output
);

    // Step 2: Register Declaration
    reg [7:0] shift_reg; // 8-bit register for shift operations

    // Step 3, 4, 5: Synchronous Reset, Parallel Load, and Serial Shift Logic
    always @(posedge clk) begin
        // Synchronous reset logic
        if (rst) begin
            // Step 3: Clear the shift register on reset
            shift_reg <= 8'b0;
            sout <= 1'b0; // Reset the serial output as well
        end
        else if (load) begin
            // Step 4: Load parallel input into the shift register
            shift_reg <= pin;
        end
        else begin
            // Step 5: Shift the register contents to the right (MSB first)
            // Fix: Shift right to output MSB first
            sout <= shift_reg[7]; // Assign MSB to sout before shifting
            shift_reg <= {1'b0, shift_reg[7:1]};
        end
    end

endmodule
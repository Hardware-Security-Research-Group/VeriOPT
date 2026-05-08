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
        end
        else if (load) begin
            // Step 4: Load parallel input into the shift register
            shift_reg <= pin;
        end
        else begin
            // Step 5: Shift the register contents to the left (MSB first)
            // Fix: Shift left to output MSB first
            shift_reg <= {shift_reg[6:0], 1'b0};
        end
    end

    // Step 6: Serial Output Assignment
    // Fix: Assign the most significant bit of the shift register to sout
    always @(posedge clk) begin
        sout <= shift_reg[7];
    end

endmodule
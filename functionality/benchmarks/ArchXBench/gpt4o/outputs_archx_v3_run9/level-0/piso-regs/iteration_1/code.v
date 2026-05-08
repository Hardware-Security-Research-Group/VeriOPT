module piso_8bit(
    input clk,          // Clock input
    input rst,          // Synchronous reset (active high)
    input load,         // Load enable signal (active high)
    input [7:0] pin,    // Parallel input
    output reg sout     // Serial output
);

    // Register to hold the data for shifting
    reg [7:0] shift_reg;

    // Always block for synchronous operations
    always @(posedge clk) begin
        if (rst) begin
            // Synchronous reset - Clear the shift register
            shift_reg <= 8'b0;
        end else if (load) begin
            // Load parallel input into the shift register
            shift_reg <= pin;
        end else begin
            // Modified Shift Operation:
            // Shift the register content to the left
            // This change ensures that the MSB is output first
            shift_reg <= {shift_reg[6:0], 1'b0};
        end
    end

    // Output Assignment:
    // Assign the most significant bit of the shift register to sout
    // This change ensures that the MSB is output first
    assign sout = shift_reg[7];

endmodule
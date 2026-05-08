module piso_8bit(
    input clk,       // Clock input
    input rst,       // Synchronous reset (active high)
    input load,      // Load enable signal (active high)
    input [7:0] pin, // Parallel input
    output sout      // Serial output
);

    // Internal 8-bit register to store the data
    reg [7:0] shift_reg;

    // Always block for synchronous reset, loading, and shifting
    always @(posedge clk) begin
        if (rst) begin
            // Implement synchronous reset to clear the shift register
            shift_reg <= 8'b0;
        end 
        else if (load) begin
            // Load parallel data into shift register when load is active
            shift_reg <= pin;
        end 
        else begin
            // Fix: Shift the data serially (left shift for MSB first)
            shift_reg <= {shift_reg[6:0], 1'b0};
        end
    end

    // Fix: Assign the most significant bit of shift register to serial output
    assign sout = shift_reg[7];

endmodule
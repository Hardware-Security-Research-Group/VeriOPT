module TopModule (
    input clk,                 // Clock signal
    input load,                // Load signal (active high)
    input ena,                 // Enable signal for shifting (active high)
    input [1:0] amount,        // 2-bit input for choosing shift direction and amount
    input [63:0] data,         // 64-bit input data for loading into the shift register
    output reg [63:0] q        // 64-bit output representing the contents of the shift register
);

    // Internal register to hold the current state of the shift register
    reg [63:0] shift_reg;

    // Always block triggered on the positive edge of the clock
    always @(posedge clk) begin
        // Step 2b: Check if the load signal is active
        if (load) begin
            // Load data[63:0] into the shift register
            shift_reg <= data;
        end
        // Step 3a: If not loading, check if shifting is enabled
        else if (ena) begin
            // Step 3b: Determine shift direction and amount based on 'amount'
            case (amount)
                2'b00: shift_reg <= shift_reg << 1;         // Shift left by 1 bit
                2'b01: shift_reg <= shift_reg << 8;         // Shift left by 8 bits
                2'b10: shift_reg <= {shift_reg[63], shift_reg[63:1]}; // Arithmetic shift right by 1 bit
                2'b11: shift_reg <= {{8{shift_reg[63]}}, shift_reg[63:8]}; // Arithmetic shift right by 8 bits
                default: shift_reg <= shift_reg;            // Default case to maintain current register state
            endcase
        end
    end

    // Step 4a: Assign the current value of the shift register to the output 'q'
    assign q = shift_reg;

endmodule
module TopModule(
    input clk,            // Clock signal
    input shift_ena,      // Shift enable signal
    input count_ena,      // Count enable signal
    input data,           // Input data to be shifted
    output reg [3:0] q    // 4-bit output representing the shift register
);

    reg [3:0] shift_reg;  // Internal 4-bit register for holding shift/counter value

    // Initialization of shift register
    initial begin
        shift_reg = 4'b0000; // Initialize shift register to zero
    end

    // Combined Shift Register and Down Counter Logic
    always @(posedge clk) begin
        if (shift_ena && !count_ena) begin
            // Fix: Ensure data is shifted into the MSB and shift others to the right
            shift_reg <= {data, shift_reg[3:1]};
        end else if (!shift_ena && count_ena) begin
            // Fix: Decrement the shift register value
            shift_reg <= shift_reg - 1;
        end
        // Note: If both `shift_ena` and `count_ena` are high, no operation is specified
    end

    // Output Assignment
    assign q = shift_reg;  // Assign the value of the shift register to output q

endmodule
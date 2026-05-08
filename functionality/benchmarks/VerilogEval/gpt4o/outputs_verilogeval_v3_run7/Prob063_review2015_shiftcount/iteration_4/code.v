module TopModule (
    input clk,            // Clock signal
    input shift_ena,      // Shift enable signal
    input count_ena,      // Count enable signal
    input data,           // Data input for shift operation
    output reg [3:0] q    // 4-bit output register
);

    // Register Declaration
    reg [3:0] shift_reg = 4'b0000;  // 4-bit register initialized to zero

    // Combined Always Block for Sequential Logic
    always @(posedge clk) begin
        // Control Logic: Handle shift and count separately
        if (shift_ena && !count_ena) begin
            // Perform left shift and input data bit from LSB side
            shift_reg <= {shift_reg[2:0], data};
        end else if (count_ena && !shift_ena) begin
            // Decrement the value of shift_reg
            shift_reg <= shift_reg - 1;
        end
        // If both shift_ena and count_ena are high, prioritize shift operation
        else if (shift_ena && count_ena) begin
            shift_reg <= {shift_reg[2:0], data};
        end

        // Output Assignment
        q <= shift_reg;
    end

endmodule
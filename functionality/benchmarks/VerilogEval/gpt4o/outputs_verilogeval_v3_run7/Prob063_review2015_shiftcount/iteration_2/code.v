module TopModule (
    input clk,            // Clock signal
    input shift_ena,      // Shift enable signal
    input count_ena,      // Count enable signal
    input data,           // Data input for shift operation
    output reg [3:0] q    // 4-bit output register
);

    // Register Declaration
    reg [3:0] shift_reg;  // 4-bit register to hold current value

    // Combined Always Block for Sequential Logic
    always @(posedge clk) begin
        // Fix: Add reset logic for initialization
        if (!shift_ena && !count_ena) begin
            // Initialize register on reset (assuming reset condition is when both enables are low)
            shift_reg <= 4'b0000;  // Reset state
        end else begin
            // Separate logic for shift and count
            if (shift_ena) begin
                // Perform left shift and input data bit from LSB side
                shift_reg <= {shift_reg[2:0], data};
            end
            if (count_ena) begin
                // Decrement the value of shift_reg
                shift_reg <= shift_reg - 1;
            end
        end
        // Output Assignment
        q <= shift_reg;
    end

endmodule
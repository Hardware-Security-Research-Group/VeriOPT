module TopModule (
    input clk,            // Clock signal
    input shift_ena,      // Shift enable signal
    input count_ena,      // Count enable signal
    input data,           // Data input for shift operation
    output reg [3:0] q    // 4-bit output register
);

    // Step 2: Register Declaration
    reg [3:0] shift_reg;  // 4-bit register to hold current value

    // Step 3: Always Block for Sequential Logic
    always @(posedge clk) begin
        // Step 4: Shifting Logic
        if (shift_ena) begin
            // Perform left shift and input data bit from LSB side
            shift_reg <= {shift_reg[2:0], data};
        end
        // Step 5: Counting Logic
        else if (count_ena) begin
            // Decrement the value of shift_reg
            shift_reg <= shift_reg - 1;
        end
    end

    // Step 7: Output Assignment
    // Assign the value of shift_reg to output q
    always @(posedge clk) begin
        q <= shift_reg;
    end

endmodule
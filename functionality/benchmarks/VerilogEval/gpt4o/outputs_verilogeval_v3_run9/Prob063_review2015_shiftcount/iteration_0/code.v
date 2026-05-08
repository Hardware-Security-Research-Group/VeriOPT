module TopModule (
    input clk,          // Clock signal
    input shift_ena,    // Shift enable signal
    input count_ena,    // Count enable signal
    input data,         // Input data for shifting
    output reg [3:0] q  // 4-bit output register
);

    // Step 2: Initialize the 4-bit Shift Register
    reg [3:0] shift_reg; // 4-bit shift register/counter

    // Step 3: Implement the Sequential Logic
    always @(posedge clk) begin
        // Step 3b.i: Check if shift_ena is high
        if (shift_ena) begin
            // Step 3b.i.a: Shift left by one position
            shift_reg <= {shift_reg[2:0], data};
        end
        // Step 3b.ii: Check if count_ena is high
        else if (count_ena) begin
            // Decrement the current value
            shift_reg <= shift_reg - 1;
        end
    end

    // Step 4: Assign the Output
    assign q = shift_reg;

endmodule
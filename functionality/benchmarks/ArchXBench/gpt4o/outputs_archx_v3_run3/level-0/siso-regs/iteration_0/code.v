module siso_8bit (
    input clk,     // Clock input
    input rst,     // Synchronous reset (active high)
    input sin,     // Serial input
    output sout    // Serial output
);

    // Step 2: Internal Register Declaration
    reg [7:0] shift_reg;  // 8-bit shift register to hold the data

    // Step 3: Synchronous Reset and Shift Logic
    always @(posedge clk) begin
        // Substep 3a: Check if rst is asserted
        if (rst) begin
            shift_reg <= 8'd0;  // Clear the register on reset
        end else begin
            // Substep 3b: Shift Logic
            shift_reg <= {shift_reg[6:0], sin};  // Shift left and insert sin
        end
    end

    // Step 4: Output Logic
    assign sout = shift_reg[7];  // Substep 4a: Output the MSB of shift_reg

endmodule
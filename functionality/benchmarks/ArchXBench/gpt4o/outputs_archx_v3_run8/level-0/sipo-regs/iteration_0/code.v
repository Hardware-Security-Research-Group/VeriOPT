module sipo_8bit(
    input clk,     // Clock input
    input rst,     // Synchronous reset (active high)
    input sin,     // Serial input
    output [7:0] pout // Parallel output
);

    // Step 2: Declare an 8-bit register to store the shifted data
    reg [7:0] shift_reg;

    // Step 3: Always block for synchronous operations
    always @(posedge clk) begin
        // Step 4: Synchronous Reset Logic
        if (rst) begin
            // Sub-step 4a: If reset is active, clear the shift register
            shift_reg <= 8'b0;
        end else begin
            // Step 5: Shift Logic
            // Sub-step 5a: Shift the register left by one position
            // Sub-step 5b: Insert the serial input bit 'sin' into the LSB
            shift_reg <= {shift_reg[6:0], sin};
        end
    end

    // Step 6: Assign Parallel Output
    // Assign the value of the shift register to the parallel output
    assign pout = shift_reg;

endmodule
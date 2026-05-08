module TopModule (
    input  clk,      // Clock input
    input  resetn,   // Active-low synchronous reset
    input  in,       // 1-bit input to the shift register
    output out       // 1-bit output from the shift register
);

    // Step 2: Register Declaration
    // Declare a 4-bit register to hold the shift register state
    reg [3:0] shift_reg;

    // Step 3: Synchronous Reset Logic and Data Shifting
    // Always block triggered on the positive edge of clock
    always @(posedge clk) begin
        // Check if resetn is low (active-low reset)
        if (!resetn) begin
            // Reset the shift register to all zeroes
            shift_reg <= 4'b0000;
        end else begin
            // Shift the register left and input the new bit
            shift_reg <= {shift_reg[2:0], in};
        end
    end

    // Step 4: Output Assignment
    // Assign the most significant bit of shift_reg to out
    assign out = shift_reg[3];

endmodule
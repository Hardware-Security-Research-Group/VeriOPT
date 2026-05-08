module sipo_8bit(
    input clk,        // Clock input
    input rst,        // Synchronous reset (active high)
    input sin,        // Serial input
    output [7:0] pout // Parallel output
);

    // Step 2: Register Declaration
    reg [7:0] shift_reg; // 8-bit shift register to store the shifted data

    // Step 3 and 4: Always block for synchronous reset and data shifting
    always @(posedge clk) begin
        // Step 3: Synchronous Reset Logic
        if (rst) begin
            shift_reg <= 8'b0; // Clear the shift register when reset is active
        end else begin
            // Step 4: Data Shifting Logic
            shift_reg <= {shift_reg[6:0], sin}; // Shift left and input serial data
        end
    end

    // Step 5: Output Assignment
    assign pout = shift_reg; // Assign the shift register to the parallel output

endmodule
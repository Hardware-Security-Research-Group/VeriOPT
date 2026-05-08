module sipo_8bit(
    input clk,       // Clock input
    input rst,       // Synchronous reset (active high)
    input sin,       // Serial input
    output [7:0] pout // Parallel output
);

    // Step 2: Register Declaration
    reg [7:0] shift_reg; // 8-bit register to hold the shifted data

    // Step 3: Synchronous Reset and Data Shifting Logic
    always @(posedge clk) begin
        // Substep 3a: Check for the synchronous reset condition
        if (rst) begin
            shift_reg <= 8'b0; // If reset is active, clear the register
        end
        else begin
            // Substep 3b: Shift the data
            shift_reg <= {shift_reg[6:0], sin}; // Shift left and insert sin into LSB
        end
    end

    // Step 4: Parallel Output Assignment
    assign pout = shift_reg; // Assign the register value to the parallel output

endmodule
module clock_div2 (
    input clk,    // System clock input
    input rst,    // Synchronous active-high reset
    output clk_out // Output clock, toggles every rising edge of input clock
);

    // Step 2 - Register Declaration:
    // Declare a 1-bit register to store the state of the divided clock output
    reg clk_out_reg;

    // Step 3 - Always Block:
    // Implement synchronous logic triggered on the rising edge of the input clock
    always @(posedge clk) begin
        // Step 4 - Reset Logic:
        // Check if the reset is active-high
        if (rst) begin
            // Reset the output clock register to 0
            clk_out_reg <= 1'b0;
        end else begin
            // Step 5 - Toggle Logic:
            // Toggle the state of the output clock register
            clk_out_reg <= ~clk_out_reg;
        end
    end

    // Step 6 - Output Assignment:
    // Assign the value of clk_out_reg to the output clk_out
    assign clk_out = clk_out_reg;

endmodule
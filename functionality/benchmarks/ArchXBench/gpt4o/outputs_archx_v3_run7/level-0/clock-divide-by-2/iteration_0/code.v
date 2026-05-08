module clock_div2 (
    input clk,    // System clock input
    input rst,    // Synchronous active-high reset
    output reg clk_out  // Output clock, toggles every rising edge of input clock
);

// Step 2: Register for Output Clock
// Define a register to store the state of the output clock
reg clk_out_reg;

// Step 3: Always Block for Clock Division
// This always block is responsible for toggling the clk_out signal
always @(posedge clk or posedge rst) begin
    // Substep 3a: Check if rst is asserted
    if (rst) begin
        // If reset is active, set clk_out_reg to 0
        clk_out_reg <= 1'b0;
    end else begin
        // Substep 3b: Toggle the clk_out_reg value
        clk_out_reg <= ~clk_out_reg;
    end
end

// Step 4: Assign Output
// Assign the value of clk_out_reg to clk_out
assign clk_out = clk_out_reg;

endmodule
module clock_div2 (
    input clk,      // System clock input
    input rst,      // Synchronous active-high reset
    output reg clk_out  // Output clock, toggles every rising edge of input clock
);

// Step 2: Register Declaration
// Register to hold the state of the output clock
reg clk_out_reg;

// Step 3: Always Block for Synchronous Logic
// Always block triggered by the rising edge of 'clk' and sensitive to 'rst'
always @(posedge clk) begin
    // Step 4: Reset Logic
    // If reset is active, clear the output to 0
    if (rst) begin
        clk_out_reg <= 1'b0;
    end else begin
        // Step 5: Toggle Logic
        // Toggle 'clk_out_reg' on every rising edge of 'clk'
        clk_out_reg <= ~clk_out_reg;
    end
end

// Step 6: Output Assignment
// Assign 'clk_out_reg' to 'clk_out'
assign clk_out = clk_out_reg;

endmodule
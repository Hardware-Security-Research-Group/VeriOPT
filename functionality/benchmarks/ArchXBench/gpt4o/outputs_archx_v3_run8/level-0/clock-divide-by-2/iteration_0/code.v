module clock_div2 (
    input clk,     // System clock input
    input rst,     // Synchronous active-high reset
    output reg clk_out // Output clock, toggles every rising edge of input clock
);

    // Step 2: Register Declaration
    reg clk_out_reg; // Register to store the state of the output clock

    // Step 3: Synchronous Logic Implementation
    always @(posedge clk or posedge rst) begin
        // Step 4: Reset Logic
        if (rst) begin
            // If reset is active, set clk_out_reg to 0
            clk_out_reg <= 1'b0;
        end else begin
            // Step 5: Toggle Logic
            // Toggle the state of clk_out_reg on each rising edge of clk
            clk_out_reg <= ~clk_out_reg;
        end
    end

    // Step 6: Output Assignment
    // Assign the value of clk_out_reg to the output clk_out
    assign clk_out = clk_out_reg;

endmodule
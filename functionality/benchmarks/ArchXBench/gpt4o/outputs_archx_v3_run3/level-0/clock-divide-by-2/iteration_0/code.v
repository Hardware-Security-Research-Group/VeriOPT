module clock_div2 (
    input clk,    // System clock input
    input rst,    // Synchronous active-high reset
    output reg clk_out // Output clock, toggles every rising edge of input clock
);

    // Step 2: Register Declaration
    reg clk_out_reg; // Register to hold the state of the output clock signal

    // Step 3: Always Block for Clock Division
    always @(posedge clk) begin
        // Reset Logic: If 'rst' is high, set 'clk_out_reg' to 0
        if (rst) begin
            clk_out_reg <= 1'b0;
        end
        // Toggle Logic: If 'rst' is low, toggle the state of 'clk_out_reg'
        else begin
            clk_out_reg <= ~clk_out_reg;
        end
    end

    // Step 4: Output Assignment
    // Assign the value of 'clk_out_reg' to the output 'clk_out'
    assign clk_out = clk_out_reg;

endmodule
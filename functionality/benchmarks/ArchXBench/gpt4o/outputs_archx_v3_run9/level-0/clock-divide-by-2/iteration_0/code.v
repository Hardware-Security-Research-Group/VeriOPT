module clock_div2 (
    input clk,    // System clock input
    input rst,    // Synchronous active-high reset
    output clk_out // Output clock, toggles every rising edge of the input clock
);

    // Step 2: Register Declaration
    reg clk_out_reg; // Register to hold the state of the output clock

    // Step 3: Always Block for Clock Division Logic
    always @(posedge clk) begin
        // Substep 3a: Check the reset signal
        if (rst) begin
            // If reset is high, reset clk_out_reg to 0
            clk_out_reg <= 1'b0;
        end else begin
            // Substep 3b: If reset is low, toggle clk_out_reg
            clk_out_reg <= ~clk_out_reg;
        end
    end

    // Step 4: Assign the clk_out_reg to the output clk_out
    assign clk_out = clk_out_reg;

endmodule
// Verilog module for an 8-bit loadable down counter.
// This module supports synchronous reset, load, and enable signals.
// It provides an output terminal count (`tc`) when the counter reaches zero.

module down_counter8 (
    input clk,             // Clock signal
    input rst,             // Synchronous active-high reset
    input load,            // Load enable (active high)
    input enable,          // Counter enable (active high)
    input [7:0] data_in,   // 8-bit input to load initial count
    output reg [7:0] count, // Output: decremented value every clock cycle
    output reg tc          // Terminal count flag (high when count is zero)
);

// Step 2: Register Declaration
reg [7:0] count_reg; // Register to store the current count value
reg tc_reg;          // Register to store the terminal count flag

// Step 3: Counter Logic
always @(posedge clk) begin
    // Fix: Modify the Counter Logic
    // If `rst` is asserted, reset `count_reg` and ensure `tc_reg` is set to 1
    if (rst) begin
        count_reg <= 8'd0;
        tc_reg <= 1'b1; // Set terminal count flag when counter is reset to 0
    end
    else begin
        // Load Logic: If `load` is asserted, load `data_in` into `count_reg`
        if (load) begin
            count_reg <= data_in;
            tc_reg <= (data_in == 8'd0); // Set terminal count if loaded value is zero
        end
        // Enable and Count Logic: If `enable` is asserted, decrement `count_reg`
        else if (enable) begin
            if (count_reg > 0) begin
                count_reg <= count_reg - 1;
                tc_reg <= (count_reg == 8'd1); // Set terminal count on the next decrement to zero
            end
            else begin
                tc_reg <= 1'b1; // Ensure terminal count is set when count is zero
            end
        end
    end
end

// Step 4: Output Assignment
// Assign the value of `count_reg` to the output `count`
assign count = count_reg;

// Assign the value of `tc_reg` to the output `tc`
assign tc = tc_reg;

endmodule
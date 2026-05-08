module down_counter8(
    input clk,               // Clock signal
    input rst,               // Synchronous active-high reset
    input load,              // Load enable (active high)
    input enable,            // Counter enable (active high)
    input [7:0] data_in,     // 8-bit input to load initial count
    output [7:0] count,      // Output: decremented value every clock cycle
    output tc                // Terminal count flag (high when count is zero)
);

    // Register to hold the current count value
    reg [7:0] count_reg;
    // Register to hold the terminal count status
    reg tc_reg;

    // Synchronous Logic for Count Register and Terminal Count
    always @(posedge clk) begin
        if (rst) begin
            // Fix: Reset the count to zero and set terminal count to 1 since count is zero
            count_reg <= 8'b0;
            tc_reg <= 1'b1;
        end else if (load) begin
            // Fix: Load the data into the count register and update terminal count
            count_reg <= data_in;
            tc_reg <= (data_in == 8'b0) ? 1'b1 : 1'b0; // Check if loaded value is zero
        end else if (enable) begin
            // Fix: Decrement the count register and update terminal count
            count_reg <= count_reg - 1;
            tc_reg <= (count_reg == 8'b1) ? 1'b1 : 1'b0; // Set tc to 1 when count reaches zero
        end
    end

    // Output Assignments
    assign count = count_reg; // Assign the count register to the count output
    assign tc = tc_reg;       // Assign the terminal count register to the tc output

endmodule
module down_counter8(
    input clk,           // Clock signal
    input rst,           // Synchronous active-high reset
    input load,          // Load enable (active high)
    input enable,        // Counter enable (active high)
    input [7:0] data_in, // 8-bit input to load initial count
    output [7:0] count,  // Output: decremented value every clock cycle
    output tc            // Terminal count flag (high when count is zero)
);

    // Declare internal registers
    reg [7:0] count_reg; // To store the current counter value
    reg tc_reg;          // To store the terminal count status

    // Implement synchronous logic for reset and counter operation
    always @(posedge clk)
    begin
        if (rst) begin
            // Reset condition: Initialize count and terminal count
            count_reg <= 8'b0;
            tc_reg <= 1'b1; // Fix: Set tc to 1 when reset
        end else begin
            if (load) begin
                // Load condition: Load data_in into count_reg
                count_reg <= data_in;
                tc_reg <= (data_in == 8'b0) ? 1'b1 : 1'b0; // Fix: Set tc based on loaded value
            end else if (enable) begin
                // Enable condition: Decrement count if non-zero
                if (count_reg != 8'b0) begin
                    count_reg <= count_reg - 1'b1;
                    tc_reg <= (count_reg == 8'b1) ? 1'b1 : 1'b0; // Fix: Set tc when count reaches zero
                end else begin
                    tc_reg <= 1'b1; // Ensure tc stays 1 when count is zero
                end
            end
        end
    end

    // Output Assignments
    assign count = count_reg; // Assign internal register to output
    assign tc = tc_reg;       // Assign terminal count status to output

endmodule
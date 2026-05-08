module down_counter8(
    input clk,           // Clock signal
    input rst,           // Synchronous active-high reset
    input load,          // Load enable (active high)
    input enable,        // Counter enable (active high)
    input [7:0] data_in, // 8-bit input to load initial count
    output [7:0] count,  // Output: decremented value every clock cycle
    output tc            // Terminal count flag (high when count is zero)
);

    // Step 1: Declare internal registers
    reg [7:0] count_reg; // To store the current counter value
    reg tc_reg;          // To store the terminal count status

    // Step 2: Implement synchronous reset logic
    // Triggered on rising edge of clk or when rst is active
    always @(posedge clk)
    begin
        if (rst) begin
            // Reset condition: Initialize count and terminal count
            count_reg <= 8'b0;
            tc_reg <= 1'b0;
        end else begin
            // Step 3: Load and Enable Logic
            if (load) begin
                // Load condition: Load data_in into count_reg
                count_reg <= data_in;
            end else if (enable) begin
                // Enable condition: Decrement count if non-zero
                if (count_reg != 8'b0) begin
                    count_reg <= count_reg - 1'b1;
                end
            end

            // Step 4: Terminal Count Logic
            // Check if the counter has reached zero
            if (count_reg == 8'b0) begin
                tc_reg <= 1'b1; // Set terminal count
            end else begin
                tc_reg <= 1'b0; // Clear terminal count
            end
        end
    end

    // Step 5: Output Assignments
    assign count = count_reg; // Assign internal register to output
    assign tc = tc_reg;       // Assign terminal count status to output

endmodule
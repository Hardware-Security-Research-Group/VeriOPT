module down_counter8(
    input clk,                // Clock signal
    input rst,                // Synchronous active-high reset
    input load,               // Load enable (active high)
    input enable,             // Counter enable (active high)
    input [7:0] data_in,      // 8-bit input to load initial count
    output reg [7:0] count,   // Output: decremented value every clock cycle
    output reg tc             // Terminal count flag (high when count is zero)
);

    // Step 2: Internal Register Declaration
    reg [7:0] count_reg;      // Register to hold the current count value
    reg tc_reg;               // Register to hold the terminal count flag

    // Step 5: Terminal Count Logic
    wire tc_next = (count_reg == 8'd0) ? 1'b1 : 1'b0;  // Calculate next value of tc

    // Step 3: Synchronous Reset Logic and Step 4: Load and Count Logic
    always @(posedge clk) begin
        if (rst) begin
            // Reset condition: Set count to 0 and tc to 0
            count_reg <= 8'd0;
            tc_reg <= 1'b0;
        end else begin
            if (load) begin
                // Load condition: Load data_in into count_reg
                count_reg <= data_in;
            end else if (enable) begin
                // Enable condition: Decrement count_reg
                count_reg <= count_reg - 8'd1;
            end

            // Update terminal count flag
            tc_reg <= tc_next;
        end
    end

    // Step 6: Output Assignment
    assign count = count_reg; // Assign current count value to output
    assign tc = tc_reg;       // Assign terminal count flag to output

endmodule
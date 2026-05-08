module down_counter8(
    input clk,                // Clock signal
    input rst,                // Synchronous active-high reset
    input load,               // Load enable (active high)
    input enable,             // Counter enable (active high)
    input [7:0] data_in,      // 8-bit input to load initial count
    output reg [7:0] count,   // Output: decremented value every clock cycle
    output reg tc             // Terminal count flag (high when count is zero)
);

    // Internal Register Declaration
    reg [7:0] count_reg;      // Register to hold the current count value

    // Synchronous Reset Logic and Load/Count Logic
    always @(posedge clk) begin
        if (rst) begin
            // Fix: Reset condition - Set count to 0 and tc to 1
            count_reg <= 8'd0;
            tc <= 1'b1;  // Terminal count should be high when reset
        end else begin
            if (load) begin
                // Load condition: Load data_in into count_reg
                count_reg <= data_in;
                // Fix: Ensure tc is set correctly after loading
                tc <= (data_in == 8'd0) ? 1'b1 : 1'b0;  // Set tc based on data_in
            end else if (enable) begin
                // Enable condition: Decrement count_reg
                if (count_reg > 8'd0)
                    count_reg <= count_reg - 8'd1;
                // Fix: Update terminal count flag correctly
                tc <= (count_reg == 8'd1) ? 1'b1 : 1'b0;  // tc should be 1 when about to reach 0
            end
        end
    end

    // Output Assignment
    assign count = count_reg; // Assign current count value to output

endmodule
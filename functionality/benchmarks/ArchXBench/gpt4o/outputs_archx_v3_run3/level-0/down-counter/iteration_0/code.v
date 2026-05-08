module down_counter8 (
    input clk,            // Clock signal
    input rst,            // Synchronous active-high reset
    input load,           // Load enable (active high)
    input enable,         // Counter enable (active high)
    input [7:0] data_in,  // 8-bit input to load initial count
    output [7:0] count,   // Output: decremented value every clock cycle
    output tc             // Terminal count flag (high when count is zero)
);

    // Step 2: Register Declaration
    reg [7:0] count_reg;  // Register to hold the current count value

    // Step 3: Wire Declaration
    wire [7:0] next_count; // Wire to hold the next count value

    // Step 4: Synchronous Reset and Load Logic
    always @(posedge clk) begin
        if (rst) begin
            // If reset is asserted, reset count_reg to 0
            count_reg <= 8'd0;
        end else if (load) begin
            // If load is asserted, load count_reg with data_in
            count_reg <= data_in;
        end else if (enable) begin
            // If enable is asserted, load count_reg with next_count
            count_reg <= next_count;
        end
    end

    // Step 5: Countdown Logic
    assign next_count = (count_reg > 8'd0) ? (count_reg - 8'd1) : count_reg;

    // Step 6: Terminal Count Logic
    assign tc = (count_reg == 8'd0) ? 1'b1 : 1'b0;

    // Step 7: Output Assignment
    assign count = count_reg;

endmodule
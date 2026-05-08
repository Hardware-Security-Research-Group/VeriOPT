module down_counter8(
    input clk,          // Clock signal
    input rst,          // Synchronous active-high reset
    input load,         // Load enable (active high)
    input enable,       // Counter enable (active high)
    input [7:0] data_in,// 8-bit input to load initial count
    output reg [7:0] count, // Output: decremented value every clock cycle
    output reg tc       // Terminal count flag (high when count is zero)
);

    // Internal register to hold the current count value
    reg [7:0] count_reg;
    // Internal register to hold the terminal count status
    reg tc_reg;

    // Always block to implement synchronous logic
    always @(posedge clk) begin
        // Fix: Ensure terminal count is high on reset
        if (rst) begin
            // Reset count and terminal count
            count_reg <= 8'd0;
            tc_reg <= 1'b1;  // Fix: Set terminal count high on reset
        end else begin
            // Fix: Ensure terminal count is low on load
            if (load) begin
                // Load the data_in value into the counter
                count_reg <= data_in;
                tc_reg <= 1'b0;  // Fix: Set terminal count low on load
            end
            // Handle counting logic
            else if (enable) begin
                // Decrement the count if not already zero
                if (count_reg != 8'd0) begin
                    count_reg <= count_reg - 1;
                end
            end
            
            // Fix: Adjust terminal count logic
            // Update terminal count based on current count value
            if (count_reg == 8'd1 && enable && !load) begin
                tc_reg <= 1'b1;  // Fix: Set terminal count high when reaching zero
            end else begin
                tc_reg <= 1'b0;  // Otherwise, terminal count is low
            end
        end
    end

    // Assign the internal register values to the module outputs
    assign count = count_reg;
    assign tc = tc_reg;

endmodule
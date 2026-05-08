module down_counter8(
    input clk,
    input rst,
    input load,
    input enable,
    input [7:0] data_in,
    output [7:0] count,
    output tc
);

// Step 1: Parameter Declaration
parameter WIDTH = 8;

// Step 2: Register Declaration
reg [WIDTH-1:0] count_reg; // register to hold the count value
reg tc_reg; // register to hold the terminal count flag

// Step 3: Reset Logic
always @(posedge clk or posedge rst) begin
    // Implementation of Step 3: Reset the count and terminal count flag when reset is asserted
    if (rst) begin
        // Fix: Reset the count to 0 and assert tc immediately after a reset
        count_reg <= 'd0;
        tc_reg <= 1'b1; 
    end else begin
        // Implementation of Step 4: Load Logic
        if (load) begin
            // Load the initial count value from data_in when load is asserted
            count_reg <= data_in;
            // Fix: Deassert tc when load is asserted
            tc_reg <= 1'b0; 
        end else if (enable) begin
            // Implementation of Step 5: Counting Logic
            if (count_reg > 'd0) begin
                // Decrement the count value on each clock cycle when enable is asserted
                count_reg <= count_reg - 1;
                // Fix: Deassert tc when count is not 0
                tc_reg <= 1'b0; 
            end else begin
                // Implementation of Step 6: Terminal Count Logic
                // Fix: Assert tc when count reaches 0
                tc_reg <= 1'b1; 
            end
        end else begin
            // Fix: If enable is not asserted, check if count is 0 and assert tc if so
            if (count_reg == 'd0) begin
                // Fix: Assert tc when count is 0 and enable is not asserted
                tc_reg <= 1'b1; 
            end else begin
                // Fix: Keep tc unchanged if count is not 0 and enable is not asserted
                tc_reg <= tc_reg;
            end
        end
    end
end

// Step 7: Output Logic
assign count = count_reg; // assign the count value to the output
assign tc = tc_reg; // assign the terminal count flag to the output

endmodule
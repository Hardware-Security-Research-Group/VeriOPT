// Implementation Step 1: Declaring the Module
module down_counter8(
    input clk,
    input rst,
    input load,
    input enable,
    input [7:0] data_in,
    output [7:0] count,
    output tc
);

// Implementation Step 2: Defining Registers
reg [7:0] count_reg; // Register to store the current count value
reg tc_reg; // Register to store the terminal count flag

// Implementation Step 3: Implementing Reset Logic
always @(posedge clk or posedge rst) begin
    // Implementation Step 3a: Resetting the counter when the rst signal is asserted
    if (rst) begin
        // Fix: Set tc_reg to 1 when count_reg is reset to 0
        count_reg <= 8'd0; // Reset count_reg to 0
        tc_reg <= 1'b1; // Reset tc_reg to 1 when count_reg is 0
    end else begin
        // Implementation Step 4: Implementing Load Logic
        if (load) begin
            // Load data_in into count_reg
            count_reg <= data_in;
            // Update tc_reg based on the loaded value
            tc_reg <= (data_in == 8'd0)? 1'b1 : 1'b0;
        end else if (enable) begin
            // Implementation Step 5: Implementing Enable and Decrement Logic
            if (count_reg > 8'd0) begin
                // Decrement count_reg by 1 on each clock cycle
                count_reg <= count_reg - 8'd1;
                // Update tc_reg based on the decremented value
                tc_reg <= (count_reg - 8'd1 == 8'd0)? 1'b1 : 1'b0;
            end else begin
                // Do not decrement count_reg if it is already 0
                count_reg <= 8'd0;
                // Implementation Step 6: Implementing Terminal Count Logic
                tc_reg <= 1'b1; // Assert tc_reg when count_reg reaches 0
            end
        end else begin
            // Fix: Update tc_reg based on the current value of count_reg when enable is 0
            tc_reg <= (count_reg == 8'd0)? 1'b1 : 1'b0;
        end
    end
end

// Implementation Step 7: Assigning Outputs
assign count = count_reg; // Assign count_reg to output count
assign tc = tc_reg; // Assign tc_reg to output tc

endmodule
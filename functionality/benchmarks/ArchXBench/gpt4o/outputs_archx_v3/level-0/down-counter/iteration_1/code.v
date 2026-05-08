module down_counter8(
    input clk,
    input rst,
    input load,
    input enable,
    input [7:0] data_in,
    output [7:0] count,
    output tc
);

// Step 2: Declare the internal signals and registers
reg [7:0] count_reg; // 8-bit register to store the current count value
reg tc_signal; // 1-bit signal to indicate when the count reaches zero

// Step 3: Implement the load logic
// Step 4: Implement the decrement logic
// Step 6: Implement the reset logic
// Fix: Assert the tc_signal immediately when the counter reaches zero after a reset
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Step 6: Reset the count_reg register when rst is asserted
        count_reg <= 8'd0;
        // Fix: Assert the tc_signal signal when the counter reaches zero after a reset
        tc_signal <= 1'b1;
    end else if (load) begin
        // Step 3: Load the data_in value into the count_reg register when load is asserted
        count_reg <= data_in;
        // Fix: Deassert the tc_signal signal when the counter is loaded with a new value
        tc_signal <= 1'b0;
    end else if (enable) begin
        // Step 4: Decrement the count_reg register by 1 when enable is asserted
        if (count_reg == 8'd1) begin
            count_reg <= count_reg - 1'd1;
            // Fix: Assert the tc_signal signal when the count reaches zero
            tc_signal <= 1'b1;
        end else if (count_reg > 8'd0) begin
            count_reg <= count_reg - 1'd1;
            // Fix: Deassert the tc_signal signal when the count is not zero
            tc_signal <= 1'b0;
        end
    end
end

// Step 5: Implement the terminal count logic
// Removed this always block as it is now handled in the previous always block

// Step 7: Assign the output ports
assign count = count_reg; // Assign the count_reg value to the count output port
assign tc = tc_signal; // Assign the tc_signal value to the tc output port

endmodule
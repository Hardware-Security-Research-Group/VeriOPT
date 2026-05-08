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
always @(posedge clk or posedge rst) begin
    // Step 3: Load the data_in value into the count_reg register when load is asserted
    if (rst) begin
        count_reg <= 8'd0; // Reset the count_reg register when rst is asserted
    end else if (load) begin
        count_reg <= data_in; // Load the data_in value into the count_reg register
    end else if (enable) begin
        // Step 4: Decrement the count_reg register by 1 on each clock cycle when enable is asserted
        count_reg <= count_reg - 1'd1; // Decrement the count_reg register
    end
end

// Step 5: Implement the terminal count logic
always @(count_reg) begin
    // Step 5: Assert the tc_signal signal when the count_reg register is zero
    if (count_reg == 8'd0) begin
        tc_signal <= 1'b1; // Assert the tc_signal signal
    end else begin
        tc_signal <= 1'b0; // Deassert the tc_signal signal
    end
end

// Step 6: Implement the reset logic
always @(posedge clk or posedge rst) begin
    // Step 6: Reset the tc_signal signal when rst is asserted
    if (rst) begin
        tc_signal <= 1'b0; // Reset the tc_signal signal
    end
end

// Step 7: Assign the output ports
assign count = count_reg; // Assign the count_reg value to the count output port
assign tc = tc_signal; // Assign the tc_signal value to the tc output port

endmodule
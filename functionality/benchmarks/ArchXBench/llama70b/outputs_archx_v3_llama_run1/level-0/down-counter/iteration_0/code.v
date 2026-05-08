module down_counter8(
    input clk,
    input rst,
    input load,
    input enable,
    input [7:0] data_in,
    output [7:0] count,
    output tc
);

// Step 1: Reset Logic
// Implement synchronous active-high reset logic to reset the counter value to zero when rst is asserted
reg [7:0] count_reg; // Register to store the counter value
reg tc_reg; // Register to store the terminal count signal

always @(posedge clk or posedge rst) begin
    // Step 1: Reset Logic
    // Reset the counter value to zero when rst is asserted
    if (rst) begin
        count_reg <= 8'd0; // Reset counter value to zero
        tc_reg <= 1'b0; // Reset terminal count signal to zero
    end 
    // Step 2: Load Logic
    // Load the data_in value into the counter when load is asserted
    else if (load) begin
        count_reg <= data_in; // Load data_in value into the counter
        tc_reg <= 1'b0; // Reset terminal count signal to zero
    end 
    // Step 3: Counter Enable and Decrement Logic
    // Decrement the counter value on each clock cycle when enable is asserted
    else if (enable) begin
        // Step 4: Terminal Count Logic
        // Assert the terminal count signal when the counter value reaches zero
        if (count_reg > 8'd0) begin
            count_reg <= count_reg - 8'd1; // Decrement counter value
            tc_reg <= 1'b0; // Reset terminal count signal to zero
        end else begin
            count_reg <= 8'd0; // Reset counter value to zero
            tc_reg <= 1'b1; // Assert terminal count signal
        end
    end
end

// Step 5: Output Logic
// Assign the decremented counter value to the count output
assign count = count_reg; // Assign counter value to count output
assign tc = tc_reg; // Assign terminal count signal to tc output

endmodule
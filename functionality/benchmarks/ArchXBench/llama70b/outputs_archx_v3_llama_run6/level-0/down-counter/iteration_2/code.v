module down_counter8(
    input clk,
    input rst,
    input load,
    input enable,
    input [7:0] data_in,
    output [7:0] count,
    output tc
);

// Step 1: Declare internal signals and registers
reg [7:0] count_reg; // 8-bit register to store the current count value
reg tc_reg; // 1-bit register to store the terminal count flag

// Step 2: Initialize internal signals and registers
always @(posedge clk or posedge rst) begin
    // Step 6: Reset the counter
    if (rst) begin
        // Reset count_reg to 0 when rst is asserted
        count_reg <= 8'd0; 
        // Fix: Set tc_reg to 1 when rst is asserted and count_reg is 0
        tc_reg <= 1'b1; // Set tc_reg to 1 when counter is reset
    end else begin
        // Step 3: Load data into the counter
        if (load) begin
            // Load data_in into count_reg when load is asserted
            count_reg <= data_in; 
            // Fix: Set tc_reg to 1 if loading 0 into the counter
            if (data_in == 8'd0) begin
                tc_reg <= 1'b1; // Set tc_reg to 1 if loading 0
            end else begin
                tc_reg <= 1'b0; // Reset tc_reg to 0 if loading non-zero value
            end
        end else begin
            // Step 4: Decrement the counter
            if (enable) begin
                // Check if count_reg is greater than 0 before decrementing
                if (count_reg > 0) begin
                    // Decrement count_reg by 1 when enable is asserted
                    count_reg <= count_reg - 1; 
                end
            end
            // Step 5: Check for terminal count
            if (count_reg == 0) begin
                // Set tc_reg to 1 if count_reg is 0
                tc_reg <= 1'b1; // Set tc_reg to 1 when counter reaches 0
            end else begin
                // Set tc_reg to 0 if count_reg is not 0
                tc_reg <= 1'b0; // Reset tc_reg to 0 if counter is not 0
            end
        end
    end
end

// Step 7: Assign output signals
// Assign count_reg to count output signal
assign count = count_reg; 
// Assign tc_reg to tc output signal
assign tc = tc_reg; 

endmodule
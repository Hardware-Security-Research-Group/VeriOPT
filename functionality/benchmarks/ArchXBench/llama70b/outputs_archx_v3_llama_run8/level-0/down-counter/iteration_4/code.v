// Step 1: Declare the module and parameters
module down_counter8(
    input clk,
    input rst,
    input load,
    input enable,
    input [7:0] data_in,
    output [7:0] count,
    output tc
);

// Step 2: Initialize the counter register
reg [7:0] count_reg; // Step 2: Declare the counter register
always @(posedge clk or posedge rst) begin // Step 2: Initialize the counter register
    if (rst) begin // Step 2: Reset condition
        count_reg <= 8'd0; // Step 2: Reset the counter register to 0
    end else begin // Step 2: Non-reset condition
        // Step 3: Implement the load logic
        if (load) begin // Step 3: Check if load signal is asserted
            count_reg <= data_in; // Step 3: Load the data_in value into the counter register
        end else if (enable) begin // Step 4: Implement the decrement logic
            // Step 4: Check if count is not zero
            if (count_reg > 8'd0) begin 
                count_reg <= count_reg - 1'd1; // Step 4: Decrement the counter register by 1
            end
        end
    end
end

// Step 5: Implement the terminal count logic
reg tc_reg; // Step 5: Declare the terminal count register
always @(posedge clk or posedge rst) begin // Step 5: Implement the terminal count logic
    if (rst) begin // Step 5: Reset condition
        // Fix: Set tc_reg to 1 when reset
        tc_reg <= 1'b1; // Step 5: Set tc_reg to 1 when reset
    end else begin // Step 5: Non-reset condition
        // Step 3: Implement the load logic
        if (load) begin // Step 3: Check if load signal is asserted
            // Fix: Set tc_reg to 0 when load signal is asserted
            tc_reg <= 1'b0; // Step 3: Set tc_reg to 0 when load signal is asserted
        end else begin 
            // Step 5: Check if count is zero
            if (count_reg == 8'd0) begin 
                // Fix: Assert the terminal count signal when count is zero
                tc_reg <= 1'b1; // Step 5: Assert the terminal count signal
            end else if (enable) begin
                // Fix: De-assert the terminal count signal when count is not zero and enable is high
                tc_reg <= 1'b0; // Step 5: De-assert the terminal count signal
            end else begin
                // Fix: Hold the previous value of tc_reg when count is not zero and enable is low
                tc_reg <= tc_reg; // Step 5: Hold the previous value of tc_reg
            end
        end
    end
end

// Step 6: Combine the logic blocks
// The logic blocks are already combined in the previous steps

// Step 7: Assign outputs
assign count = count_reg; // Step 7: Assign the counter register value to the count output
assign tc = tc_reg; // Step 7: Assign the terminal count register value to the tc output

endmodule
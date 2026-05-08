module down_counter8(
    input clk,
    input rst,
    input load,
    input enable,
    input [7:0] data_in,
    output [7:0] count,
    output tc
);

// Step 2: Register Declaration
reg [7:0] count_reg; // Register to hold the current count value
reg tc_reg; // Register to hold the terminal count flag

// Step 1: Module Declaration (already done above)

// Step 6: Reset Logic
always @(posedge clk or posedge rst) begin
    if (rst) begin // If reset is asserted
        // Reset count_reg to zero and deassert tc_reg
        count_reg <= 8'd0;
        tc_reg <= 1'b0;
    end else begin
        // Step 3: Load Logic
        if (load) begin // If load is asserted
            // Load data_in into count_reg
            count_reg <= data_in;
        end else if (enable) begin // If enable is asserted
            // Step 4: Decrement Logic
            if (count_reg > 8'd0) begin // If count_reg is not zero
                // Decrement count_reg by 1
                count_reg <= count_reg - 8'd1;
            end else begin // If count_reg is zero
                // Do not decrement count_reg
                count_reg <= count_reg;
            end
        end // If enable is not asserted, do not decrement count_reg
    end
end

// Step 5: Terminal Count Logic
always @(posedge clk) begin
    if (count_reg == 8'd0) begin // If count_reg is zero
        // Assert tc_reg
        tc_reg <= 1'b1;
    end else begin // If count_reg is not zero
        // Deassert tc_reg
        tc_reg <= 1'b0;
    end
end

// Step 7: Output Assignments
assign count = count_reg; // Assign output count to count_reg
assign tc = tc_reg; // Assign output tc to tc_reg

// Step 8: Synchronization (already done in always blocks)
// Step 9: Glitch-Free Operation (already ensured by using proper synchronization techniques)

endmodule
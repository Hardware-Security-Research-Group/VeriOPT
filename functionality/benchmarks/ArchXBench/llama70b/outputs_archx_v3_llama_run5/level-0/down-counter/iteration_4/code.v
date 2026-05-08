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
        // Reset count_reg to zero and set tc_reg to 1 (fix: set tc_reg to 1 when counter is reset to zero)
        count_reg <= 8'd0;
        tc_reg <= 1'b1; // Fix: Set tc_reg to 1 when counter is reset to zero
    end else begin
        if (load) begin // If load is asserted
            // Load data_in into count_reg and deassert tc_reg (fix: deassert tc_reg when loading a new value)
            count_reg <= data_in;
            tc_reg <= 1'b0; // Fix: Deassert tc_reg when loading a new value
        end else if (enable) begin // If enable is asserted
            if (count_reg > 8'd0) begin // If count_reg is not zero
                // Decrement count_reg by 1 and deassert tc_reg (fix: deassert tc_reg when decrementing)
                count_reg <= count_reg - 8'd1;
                tc_reg <= 1'b0; // Fix: Deassert tc_reg when decrementing
            end else begin // If count_reg is zero
                // Do not decrement count_reg and assert tc_reg (fix: assert tc_reg when count_reg reaches zero)
                count_reg <= count_reg;
                tc_reg <= 1'b1; // Fix: Assert tc_reg when count_reg reaches zero
            end
        end else begin // If enable is not asserted
            // Do not decrement count_reg
            count_reg <= count_reg;
            // If count_reg is zero and load is not asserted, assert tc_reg; otherwise, deassert tc_reg (fix: update tc_reg based on count_reg and load)
            if (count_reg == 8'd0 && !load) begin
                tc_reg <= 1'b1; // Fix: Assert tc_reg when count_reg is zero and load is not asserted
            end else begin
                tc_reg <= 1'b0; // Fix: Deassert tc_reg when count_reg is not zero or load is asserted
            end
        end
    end
end

// Step 7: Output Assignments
assign count = count_reg; // Assign output count to count_reg
assign tc = tc_reg; // Assign output tc to tc_reg

// Step 8: Synchronization (already done in always blocks)
// Step 9: Glitch-Free Operation (already ensured by using proper synchronization techniques)

endmodule
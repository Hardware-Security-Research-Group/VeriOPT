module down_counter8(
    input clk,
    input rst,
    input load,
    input enable,
    input [7:0] data_in,
    output [7:0] count,
    output tc
);

reg [7:0] count_reg; // Register to store the current count value
reg tc_reg; // Register to store the terminal count flag

always @(posedge clk or negedge rst) begin
    // Step 1: Reset the count_reg and tc_reg registers when rst is low
    if (!rst) begin
        count_reg <= 8'd0;
        tc_reg <= 1'b0;
    end
    // Step 2: Load the data_in value into the count_reg register when load is high
    else if (load) begin
        count_reg <= data_in;
        // Fix: Set tc_reg to 0 when loading a new value
        tc_reg <= 1'b0;
    end
    // Step 3: Decrement the count_reg register when enable is high
    else if (enable) begin
        if (count_reg == 8'd0) begin
            // Fix: Set tc_reg to 1 only when count_reg reaches 0 and enable is high
            // Do not set tc_reg here, instead use a continuous assignment
            count_reg <= 8'd0;
        end
        else begin
            count_reg <= count_reg - 1;
            // Fix: Reset tc_reg to 0 when count_reg is not 0
            // Do not set tc_reg here, instead use a continuous assignment
        end
    end
end

// Step 4: Assign the count_reg register to the count output port
assign count = count_reg;
// Step 5: Assign the tc output port based on the enable signal and count_reg value
// Fix: Set tc to 1 only when count_reg is 0 and enable is high
assign tc = (enable && (count_reg == 8'd0)) ? 1'b1 : 1'b0;

endmodule
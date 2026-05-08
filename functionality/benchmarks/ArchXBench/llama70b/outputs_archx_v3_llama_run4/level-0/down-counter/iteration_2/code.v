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

// Step 1: Initialize the count_reg register when rst is low
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Fix: Initialize count_reg to 0 when rst is low
        count_reg <= 8'd0;
    end
    // Step 2: Handle the load signal
    else if (load) begin
        // Fix: Load the data_in value into the count_reg register when load is high
        count_reg <= data_in;
    end
    // Step 3: Handle the enable signal
    else if (enable) begin
        if (count_reg == 8'd0) begin
            // Fix: Do not decrement count_reg when it is already 0
            count_reg <= 8'd0;
        end
        else begin
            // Fix: Decrement count_reg when enable is high and count_reg is not 0
            count_reg <= count_reg - 1;
        end
    end
    // Step 4: Handle the case when neither load nor enable is high
    else begin
        // Fix: Do not change count_reg when neither load nor enable is high
        count_reg <= count_reg;
    end
end

// Step 5: Assign the count_reg register to the count output port
assign count = count_reg;
// Step 6: Assign the tc output port based on the count_reg value and enable signal
// Fix: Set tc to 1 only when count_reg is 0 and enable is high
assign tc = (count_reg == 8'd0 && enable) ? 1'b1 : 1'b0;

endmodule
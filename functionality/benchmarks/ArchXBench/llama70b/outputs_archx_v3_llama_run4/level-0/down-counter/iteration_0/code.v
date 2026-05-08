module down_counter8(
    input clk,
    input rst,
    input load,
    input enable,
    input [7:0] data_in,
    output [7:0] count,
    output tc
);

// Step 1: Declare the module and its ports
// (Already done in the module declaration)

// Step 2: Declare the internal registers and wires
reg [7:0] count_reg; // Register to store the current count value
reg tc_reg; // Register to store the terminal count flag
wire [7:0] loaded_value; // Internal wire for the loaded value
wire [7:0] decremented_value; // Internal wire for the decremented value

// Step 3: Implement the load logic
always @(posedge clk or posedge rst) begin
    // If rst is asserted, reset the count_reg register to zero
    if (rst) begin
        count_reg <= 8'd0;
    end
    // If load is asserted, load the data_in value into the count_reg register
    else if (load) begin
        count_reg <= data_in;
    end
    // If enable is asserted, decrement the count_reg register
    else if (enable) begin
        count_reg <= count_reg - 1;
    end
end

// Step 4: Implement the decrement logic
// (Already done in the always block above)

// Step 5: Implement the terminal count logic
always @(posedge clk) begin
    // Check if the count_reg register is zero and set the tc_reg register accordingly
    if (count_reg == 8'd0) begin
        tc_reg <= 1'b1;
    end
    // If the count_reg register is not zero, reset the tc_reg register
    else if (enable) begin
        tc_reg <= 1'b0;
    end
end

// Step 6: Implement the reset logic
// (Already done in the always block above)

// Step 7: Assign the output ports
assign count = count_reg; // Assign the count_reg register to the count output port
assign tc = tc_reg; // Assign the tc_reg register to the tc output port

// Step 8: Implement the clock edge detection
// (Already done in the always blocks above)

endmodule
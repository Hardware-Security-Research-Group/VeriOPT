module down_counter8(
    input clk,
    input rst,
    input load,
    input enable,
    input [7:0] data_in,
    output [7:0] count,
    output tc
);

// step 2: Define the internal registers and wires
reg [7:0] count_reg; // register to store the current count value
wire tc_wire; // wire to store the terminal count signal

// step 3: Implement the load and reset logic
always @(posedge clk or posedge rst) begin
    // step 3a: If rst is asserted, reset count_reg to 0
    if (rst) begin
        count_reg <= 8'd0;
    end
    // step 3b: If load is asserted, load data_in into count_reg
    else if (load) begin
        count_reg <= data_in;
    end
    // step 3c: If enable is asserted and load is not asserted, decrement count_reg by 1
    else if (enable) begin
        count_reg <= count_reg - 1'd1;
    end
    // step 3d: If neither load nor enable is asserted, keep count_reg unchanged
    else begin
        count_reg <= count_reg;
    end
end

// step 4: Implement the terminal count logic
assign tc_wire = (count_reg == 8'd0) ? 1'b1 : 1'b0;

// step 5: Implement the output assignments
assign count = count_reg; // assign count_reg to count[7:0]
assign tc = tc_wire; // assign tc_wire to tc

// step 6: Ensure glitch-free operation and reliable reset behavior
// This is handled by the always block in step 3, which uses synchronous reset and always blocks to handle the load, decrement, and reset operations.

endmodule
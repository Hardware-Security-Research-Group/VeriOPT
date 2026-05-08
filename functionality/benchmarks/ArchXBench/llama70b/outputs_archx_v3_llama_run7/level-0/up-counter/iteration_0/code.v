// Step 1: Declare the module and its ports
module up_counter8(
    input clk,
    input rst,
    output [7:0] count
);

// Step 2: Initialize the counter register
reg [7:0] count_reg; // Declare an 8-bit register to store the current count value

// Step 3: Implement the synchronous reset and increment logic
always @(posedge clk or posedge rst) begin
    // If rst is high, reset the count register to 0
    if (rst) begin
        count_reg <= 8'd0; // Reset the count register to 0
    end else begin
        // Increment the count register by 1 on every positive edge of clk
        count_reg <= count_reg + 1'd1; // Increment the count register by 1
    end
end

// Step 4: Implement the wrap-around logic to prevent overflow
// Not necessary in this case since the problem statement doesn't specify it

// Step 5: Assign the output
assign count = count_reg; // Assign the value of the count register to the output count[7:0]

endmodule
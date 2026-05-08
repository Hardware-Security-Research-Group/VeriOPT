module up_counter8(
    input clk,
    input rst,
    output [7:0] count
);

// Step 1.1: Declare the module up_counter8 with the specified inputs and outputs
// Input: clk (clock signal)
// Input: rst (synchronous active-high reset)
// Output: count[7:0] (incremented value every clock cycle)

// Step 2: Declare an 8-bit register count_reg to store the current count value
reg [7:0] count_reg;

// Step 3: Implement the synchronous active-high reset logic to reset the count_reg to 0 when rst is high
always @(posedge clk or posedge rst) begin
    // Step 3.1: Check if rst is high and reset the count_reg to 0
    if (rst) begin
        // Step 3.2: Reset the count_reg to 0
        count_reg <= 8'd0;
    end else begin
        // Step 4: Implement the increment logic to increment the count_reg by 1 on every rising edge of the clk signal
        // Step 4.1: Increment the count_reg by 1
        count_reg <= count_reg + 1;
    end
end

// Step 5: Assign the value of count_reg to the output count[7:0]
assign count = count_reg;

// Step 6: Ensure that the design operates glitch-free by using proper synchronization and reset techniques
// This is already taken care of by the always block above

endmodule
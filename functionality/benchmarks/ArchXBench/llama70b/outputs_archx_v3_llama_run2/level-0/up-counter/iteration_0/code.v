module up_counter8(
    input clk,
    input rst,
    output [7:0] count
);

// Step 1: Declare the module
// Module up_counter8 is declared with the specified input and output ports
// Input: clk (clock signal), rst (synchronous active-high reset)
// Output: count[7:0] (output: incremented value every clock cycle)

// Step 2: Declare the internal register
// Declare an 8-bit register count_reg to store the current count value
reg [7:0] count_reg;

// Step 3: Implement the reset logic
// On the rising edge of the rst signal, reset the count_reg to zero
always @(posedge rst or posedge clk) begin
    // Step 4: Implement the reset logic
    if (rst) begin
        // Reset the count_reg to zero
        count_reg <= 8'd0;
    end else begin
        // Step 5: Implement the increment logic
        // On the rising edge of the clk signal, increment the count_reg by 1
        // Step 6: Handle overflow
        // If count_reg is at its maximum value (255), it will naturally wrap around to zero
        // This is because the count_reg is an 8-bit unsigned integer and will overflow to zero when incremented beyond its maximum value
        count_reg <= count_reg + 1'd1;
    end
end

// Step 7: Assign the output
// Assign the value of count_reg to the output port count[7:0]
assign count = count_reg;

endmodule
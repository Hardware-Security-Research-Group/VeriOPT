module up_counter8(
    input clk,
    input rst,
    output [7:0] count
);

// Step 1: Declare the internal register to store the current count value
reg [7:0] count_reg;

// Step 2: Implement the reset and increment logic
// We will use a single always block to handle both reset and increment logic
always @(posedge clk) begin
    // Step 3: Implement the reset logic
    // If the reset signal is high, reset the count_reg to zero
    if (rst) begin
        // Reset the counter
        count_reg <= 8'd0;
    end else begin
        // Step 4: Implement the increment logic
        // If the reset signal is low, increment the count_reg by 1
        count_reg <= count_reg + 1'd1;
    end
end

// Step 5: Assign the output
// Assign the value of count_reg to the output port count[7:0]
assign count = count_reg;

endmodule
module up_counter8(
    input clk,
    input rst,
    output [7:0] count
);

// Step 1: Declare the module and its ports
// (already done in the module declaration)

// Step 2: Define the internal register for the counter
reg [7:0] count_reg; // internal register to store the count value

// Step 3: Implement the synchronous increment logic
// Step 4: Implement the reset logic
always @(posedge clk) begin
    // Step 3: Increment the count_reg on the rising edge of the clock
    // Step 4: Reset the count_reg to 0 when the reset signal is active
    if (rst) begin
        // Step 4: Reset the count_reg to 0
        count_reg <= 8'd0;
    end else begin
        // Step 3: Increment the count_reg
        count_reg <= count_reg + 8'd1;
    end
end

// Step 5: Assign the output
// Assign the value of count_reg to the output count[7:0]
assign count = count_reg;

// Step 6: Ensure glitch-free operation and reliable reset behavior
// (already ensured by using a synchronous reset)

endmodule
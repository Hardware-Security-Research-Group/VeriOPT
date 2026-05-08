// Step 1: Declare the module and parameters
module up_counter8(
    input clk,        // Clock signal
    input rst,        // Synchronous active-high reset
    output [7:0] count // Output: incremented value every clock cycle
);

// Step 2: Initialize the counter register
reg [7:0] count_reg = 8'd0; // Initialize count to 0
// Step 2a: Declare the counter register
// Step 2b: Initialize the counter to zero when the synchronous reset rst is high

// Step 3 & 5: Implement the increment and reset logic
always @(posedge clk or posedge rst) begin
    // Step 5a: Reset logic
    if (rst) begin 
        // Reset count_reg to 0 when rst is high
        count_reg <= 8'd0;
    end else begin // Step 3: Increment logic
        // Step 3a: On the rising edge of the clock clk, increment the count_reg by 1
        // Step 3b: Ensure the counter wraps around to 0 after reaching 255
        count_reg <= count_reg + 8'd1; // Increment count
    end
end

// Step 4: Assign output
// Step 4a: Assign the value of count_reg to the output count[7:0]
assign count = count_reg;

endmodule
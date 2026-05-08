module up_counter8(
    input clk,      // Clock signal
    input rst,      // Synchronous active-high reset
    output [7:0] count // Output: incremented value every clock cycle
);

// Step 2: Register Declaration
// Declare an 8-bit register to hold the current count value
reg [7:0] count_reg;

// Step 3: Always Block for Counter Logic
// Create an always block sensitive to the positive edge of the clock
always @(posedge clk) begin
    // Step 4: Reset Logic (Synchronous)
    // Check if the reset signal is active
    if (rst) begin
        // If reset is high, set the count register to 0
        count_reg <= 8'b0;
    end else begin
        // Step 5: Counting Logic
        // Increment the count register by 1 on each clock cycle
        count_reg <= count_reg + 1'b1;
    end
end

// Step 6: Output Assignment
// Assign the value of count_reg to the output count
assign count = count_reg;

endmodule
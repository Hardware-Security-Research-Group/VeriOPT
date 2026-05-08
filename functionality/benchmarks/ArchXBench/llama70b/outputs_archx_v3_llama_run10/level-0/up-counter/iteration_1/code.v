// Step 1: Declare the module and parameters
module up_counter8(
    input clk,        // Clock signal
    input rst,        // Synchronous active-high reset
    output [7:0] count // Output: incremented value every clock cycle
);

// Step 2: Initialize the counter register
reg [7:0] count_reg = 8'd0; // Initialize count to 0

// Step 3 & 5: Implement the increment and reset logic
// Fix: Changed the sensitivity list to only posedge clk to ensure the counter only increments on the positive edge of clk
always @(posedge clk) begin
    // Fix: Check for reset condition rst inside the always block
    if (rst) begin // Step 5a: Reset logic
        // Fix: Reset count_reg to 0 when rst is high
        count_reg <= 8'd0;
    end else begin // Step 3: Increment logic
        // Fix: Explicitly handle the rollover condition
        if (count_reg == 8'd255) begin // Rollover condition
            // Fix: Reset count_reg to 0 when it reaches 255
            count_reg <= 8'd0;
        end else begin
            // Fix: Increment count_reg by 1
            count_reg <= count_reg + 8'd1; // Increment count
        end
    end
end

// Step 4: Assign output
// Fix: Assign count_reg to output count
assign count = count_reg;

endmodule
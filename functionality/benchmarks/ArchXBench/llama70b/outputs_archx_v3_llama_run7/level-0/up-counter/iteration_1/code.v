// Step 1: Declare the module and its ports
module up_counter8(
    input clk,
    input rst,
    output [7:0] count
);

// Step 2: Initialize the counter register
reg [7:0] count_reg; // Declare an 8-bit register to store the current count value

// Step 3: Implement the synchronous reset and increment logic
always @(posedge clk) begin
    // If rst is high, reset the count register to 0
    if (rst) begin
        count_reg <= 8'd0; // Reset the count register to 0
    end else begin
        // Increment the count register by 1 on every positive edge of clk
        // and handle the overflow case
        if (count_reg == 8'd255) begin
            // Fix: Handle the overflow case correctly
            // When the count reaches 255, reset it to 0
            count_reg <= 8'd0; // Reset the count register to 0
        end else begin
            // Fix: Increment the count register by 1
            count_reg <= count_reg + 1'd1; // Increment the count register by 1
        end
    end
end

// Step 4: Assign the output
assign count = count_reg; // Assign the value of the count register to the output count[7:0]

endmodule
module up_counter8(
    input clk,
    input rst,
    output [7:0] count
);

// Initialize the counter register to 0
reg [7:0] count_reg = 8'd0;

// Implement the reset logic and increment logic
always @(posedge clk or posedge rst) begin
    // Check if the reset signal is high
    if (rst) begin // Reset count_reg to 0 when rst is high
        // Reset the counter register to 0
        count_reg <= 8'd0; 
    end else begin // Increment count_reg when rst is low and clk is rising
        // Check if the counter is 0
        if (count_reg == 8'd0) begin // Set count_reg to 1 when it is 0
            // Set the counter register to 1
            count_reg <= 8'd1; 
        end else if (count_reg == 8'd255) begin // Rollover to 0 when count_reg reaches 255
            // Reset the counter register to 0
            count_reg <= 8'd0;
        end else begin
            // Increment the counter register by 1
            count_reg <= count_reg + 8'd1; 
        end
    end
end

// Assign the output
// Assign the count_reg value to the output port count
assign count = count_reg;

endmodule
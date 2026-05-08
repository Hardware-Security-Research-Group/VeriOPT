// Define the module and its ports (Step 1)
module up_counter8(
    input clk,
    input rst,
    output [7:0] count
);

// Declare the internal registers and wires (Step 2)
reg [7:0] count_reg;

// Implement the reset and increment logic (Step 3 and Step 4)
always @(posedge clk or posedge rst) begin
    // Step 3: Implement the reset logic
    if (rst) begin
        // Reset the count_reg to 0
        count_reg <= 8'd0;
    end else begin
        // Step 4: Implement the increment logic
        // Increment the count_reg by 1, handling overflow
        if (count_reg == 8'd255) begin
            count_reg <= 8'd0;
        end else begin
            count_reg <= count_reg + 1;
        end
    end
end

// Assign the output (Step 5)
assign count = count_reg;

endmodule
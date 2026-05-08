module multi_pipe_8bit(
    input clk,
    input rst_n,
    input mul_en_in,
    input [7:0] mul_a,
    input [7:0] mul_b,
    output reg mul_en_out,
    output reg [15:0] mul_out
);

// Fix 1: Add a pipelining stage to handle the multiplication operation
reg [7:0] mul_a_reg;
reg [7:0] mul_b_reg;
reg [15:0] product;
reg [15:0] product_reg;

// Fix 2: Correctly handle mul_en_in
always @(posedge clk or negedge rst_n) begin
    // Step 2: Sample the input enable signal and store it in mul_en_out_reg
    if (~rst_n) begin
        mul_a_reg <= 8'b0;
        mul_b_reg <= 8'b0;
        product <= 16'b0;
    end else if (mul_en_in) begin
        // Fix 3: Only perform the multiplication when mul_en_in is high
        mul_a_reg <= mul_a;
        mul_b_reg <= mul_b;
    end
end

// Fix 4: Perform the multiplication operation
always @(posedge clk) begin
    // Step 4: Perform the multiplication operation
    if (mul_en_in) begin
        product <= mul_a_reg * mul_b_reg;
    end
end

// Fix 5: Add another pipelining stage to handle the output
always @(posedge clk) begin
    // Step 5: Assign the output product value based on the output enable signal and the value in product_reg
    if (mul_en_in) begin
        product_reg <= product;
        mul_en_out <= 1'b1;
        mul_out <= product_reg;
    end else begin
        mul_en_out <= 1'b0;
        mul_out <= 16'b0;
    end
end

endmodule
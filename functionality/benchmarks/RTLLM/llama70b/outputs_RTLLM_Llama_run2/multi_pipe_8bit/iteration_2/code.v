module multi_pipe_8bit(
    input clk,
    input rst_n,
    input mul_en_in,
    input [7:0] mul_a,
    input [7:0] mul_b,
    output reg mul_en_out,
    output reg [15:0] mul_out
);

// Fix 1: Correctly implement the pipelining stages
reg [7:0] mul_a_reg;
reg [7:0] mul_b_reg;
reg [15:0] product;
reg [15:0] product_reg;

// Fix 2: Correctly handle mul_en_in
always @(posedge clk or negedge rst_n) begin
    // Step 2: Sample the input enable signal and store it in mul_en_out_reg
    if (~rst_n) begin
        // Reset all registers to 0
        mul_a_reg <= 8'b0;
        mul_b_reg <= 8'b0;
        product <= 16'b0;
        product_reg <= 16'b0;
    end else if (mul_en_in) begin
        // Fix 3: Only perform the multiplication when mul_en_in is high
        mul_a_reg <= mul_a;
        mul_b_reg <= mul_b;
    end
end

// Fix 4: Correctly calculate product
always @(posedge clk) begin
    if (mul_en_in) begin
        // Calculate the product of mul_a_reg and mul_b_reg
        product <= mul_a_reg * mul_b_reg;
    end else begin
        // Reset product to 0 when mul_en_in is low
        product <= 16'b0;
    end
end

// Fix 5: Correctly handle mul_en_out and mul_out
always @(posedge clk) begin
    if (mul_en_in) begin
        // Assign product_reg to product
        product_reg <= product;
        // Set mul_en_out to 1
        mul_en_out <= 1'b1;
        // Assign mul_out to product_reg
        mul_out <= product_reg;
    end else begin
        // Reset mul_en_out and mul_out to 0
        mul_en_out <= 1'b0;
        mul_out <= 16'b0;
    end
end

// Add a small delay to account for pipelining latency
reg [15:0] result;
always @(posedge clk) begin
    result <= mul_out;
end

endmodule
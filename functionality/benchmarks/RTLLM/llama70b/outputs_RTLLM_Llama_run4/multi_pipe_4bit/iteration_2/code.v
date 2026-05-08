module multi_pipe_4bit #(
    parameter size = 4
)(
    input clk,
    input rst_n,
    input [size-1:0] mul_a,
    input [size-1:0] mul_b,
    output reg [2*size-1:0] mul_out
);

// Step 1: Define the module and parameters
// (already defined in the module declaration)

// Step 2: Extend the input signals
// Extend the input signals mul_a and mul_b by adding "size" number of zero bits at the most significant bit positions
wire [2*size-1:0] mul_a_ext;
assign mul_a_ext = { {size{1'b0}}, mul_a };
wire [2*size-1:0] mul_b_ext;
assign mul_b_ext = { {size{1'b0}}, mul_b };

// Step 3: Perform multiplication operation
// Use a for loop to calculate the partial products
reg [2*size-1:0] partial_product [size];
integer i;
always @(mul_a, mul_b) begin
    // Fix: Replaced generate block with for loop to calculate partial products
    for (i = 0; i < size; i = i + 1) begin
        // For each bit position i from 0 to size-1, calculate the partial product as follows:
        // If the corresponding bit in the multiplier is 1, left-shift the multiplicand (mul_a_ext) by i positions
        // If the corresponding bit in the multiplier is 0, set the partial product to 0 ('d0)
        if (mul_b[i]) begin
            partial_product[i] = mul_a_ext << i;
        end else begin
            partial_product[i] = 'd0;
        end
    end
end

// Step 4: Add partial products
// Use registers to store the intermediate sum values
reg [2*size-1:0] reg_sum_1;
reg [2*size-1:0] reg_sum_2;
reg [2*size-1:0] temp_sum;

always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        // If the reset signal (rst_n) is low, indicating a reset condition, set the registers to 0
        reg_sum_1 <= 'd0;
        reg_sum_2 <= 'd0;
    end else begin
        // Fix: Initialize temp_sum to 0
        temp_sum = 'd0;
        // Add the partial products to temp_sum
        for (i = 0; i < size; i = i + 1) begin
            temp_sum = temp_sum + partial_product[i];
        end
        // Assign the result to reg_sum_1
        reg_sum_1 <= temp_sum;
        // Assign reg_sum_1 to reg_sum_2
        reg_sum_2 <= reg_sum_1;
    end
end

// Step 5: Calculate the final product
// On the positive edge of the clock signal (clk) or the falling edge of the reset signal (rst_n), calculate the final product
always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        // If the reset signal (rst_n) is low, indicating a reset condition, set the product output (mul_out) to 0
        mul_out <= 'd0;
    end else begin
        // If the reset signal (rst_n) is high, update the product output (mul_out) with the sum of the registers (reg_sum_2)
        // Fix: Added a delay of one clock cycle to allow reg_sum_2 to settle
        if (reg_sum_2 == 'd0) begin
            mul_out <= 'd0;
        end else begin
            mul_out <= reg_sum_2;
        end
    end
end

// Step 6: Implement the pipeline stages
// (already implemented in the previous steps)

endmodule
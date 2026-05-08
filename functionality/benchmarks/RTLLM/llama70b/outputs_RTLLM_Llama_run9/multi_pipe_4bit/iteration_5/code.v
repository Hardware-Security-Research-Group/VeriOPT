// Module Declaration: Step 1
module multi_pipe_4bit #(
    parameter size = 4
) (
    input clk,
    input rst_n,
    input [size-1:0] mul_a,
    input [size-1:0] mul_b,
    output reg [2*size-1:0] mul_out
);

// Parameter Declaration: Step 2
// parameter size = 4 (already declared)

// Signal Extension: Step 3
// Extend the input signals mul_a and mul_b by adding "size" number of zero bits at the most significant bit positions
wire [2*size-1:0] mul_a_ext;
assign mul_a_ext = { {size{1'b0}}, mul_a }; // Step 3: Extend mul_a
wire [2*size-1:0] mul_b_ext;
assign mul_b_ext = { {size{1'b0}}, mul_b }; // Step 3: Extend mul_b

// Fix: Register to store the value of mul_b
reg [size-1:0] mul_b_reg;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        mul_b_reg <= 'd0;
    end else begin
        mul_b_reg <= mul_b;
    end
end

// Multiplication Operation: Step 4
// Use a generate block to perform multiplication for each bit position of the multiplier mul_b and generate the partial products
reg [2*size-1:0] partial_products [size-1:0];

// Partial Product Calculation: Step 5
// For each bit position i from 0 to size-1, calculate the partial product as follows:
// - If the corresponding bit in the multiplier is 1, left-shift the multiplicand by i positions
// - If the corresponding bit in the multiplier is 0, set the partial product to 0
reg [size-1:0] mul_b_reg_local [size-1:0];
always @(*) begin
    for (int i = 0; i < size; i++) begin
        mul_b_reg_local[i] = mul_b_reg;
    end
end

genvar i;
generate
    for (i = 0; i < size; i++) begin
        // Step 5: Partial Product Calculation
        // Fix: Conditional statement to check if the corresponding bit in the multiplier is 1
        if (mul_b_reg_local[i][i] == 1'b1) begin
            // Fix: Left-shift the multiplicand by i positions
            assign partial_products[i] = { {size{1'b0}}, mul_a } << i;
        end else begin
            assign partial_products[i] = 'd0;
        end
    end
endgenerate

// Add of Partial Products: Step 6
// Use registers to store the intermediate sum values
reg [2*size-1:0] sum1;
reg [2*size-1:0] sum2;

// Register Update: Step 7
// On the positive edge of the clock signal clk or the falling edge of the reset signal rst_n, perform add operations
always @(posedge clk or negedge rst_n) begin
    // Step 7: Register Update
    if (!rst_n) begin
        // If the reset signal rst_n is low, indicating a reset condition, set the registers to 0
        sum1 <= 'd0;
        sum2 <= 'd0;
    end else begin
        // If the reset signal rst_n is high, update the registers with the sum of the corresponding partial products
        // Fix: Using a temporary variable to store the sum of partial products
        reg [2*size-1:0] temp_sum;
        temp_sum = 'd0;
        for (int j = 0; j < size; j++) begin
            // Fix: Using a blocking assignment to update the temporary sum
            temp_sum = temp_sum + partial_products[j];
        end
        sum1 <= temp_sum;
        sum2 <= sum1;
    end
end

// Final Product Calculation: Step 8
// On the positive edge of the clock signal clk or the falling edge of the reset signal rst_n, calculate the final product
always @(posedge clk or negedge rst_n) begin
    // Step 8: Final Product Calculation
    if (!rst_n) begin
        // If the reset signal rst_n is low, indicating a reset condition, set the product output mul_out to 0
        mul_out <= 'd0;
    end else begin
        // If the reset signal rst_n is high, update the product output mul_out with the sum of registers
        mul_out <= sum2;
    end
end

endmodule
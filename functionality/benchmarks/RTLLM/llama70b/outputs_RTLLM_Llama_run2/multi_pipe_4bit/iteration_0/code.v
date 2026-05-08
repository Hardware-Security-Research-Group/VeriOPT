module multi_pipe_4bit #(
    parameter size = 4
)(
    input clk,
    input rst_n,
    input [size-1:0] mul_a,
    input [size-1:0] mul_b,
    output [2*size-1:0] mul_out
);

// Step 1: Define the module and parameters
// (Already done in the module definition)

// Step 2: Extend the input signals
// Extend the input signals (mul_a and mul_b) by adding "size" number of zero bits at the most significant bit positions.
wire [2*size-1:0] ext_mul_a; // extended multiplicand
assign ext_mul_a = { {size{1'b0}}, mul_a }; // extend multiplicand with zeros

wire [2*size-1:0] ext_mul_b; // extended multiplier
assign ext_mul_b = { {size{1'b0}}, mul_b }; // extend multiplier with zeros

// Step 3: Perform multiplication operation
// Use a generate block to perform multiplication for each bit position of the multiplier (mul_b) and generate the partial products.
reg [2*size-1:0] partial_products [size-1:0]; // array to store partial products
genvar i;
generate
    for (i = 0; i < size; i = i + 1) begin
        // For each bit position i from 0 to size-1, calculate the partial product as follows:
        // If the corresponding bit in the multiplier is 1, left-shift the multiplicand by i positions.
        // If the corresponding bit in the multiplier is 0, set the partial product to 0 ('d0).
        if (ext_mul_b[i])
            assign partial_products[i] = ext_mul_a << i;
        else
            assign partial_products[i] = 'd0;
    end
endgenerate

// Step 4: Add partial products
// Use registers to store the intermediate sum values.
reg [2*size-1:0] sum_regs [1:0]; // registers to store intermediate sum values
always @(posedge clk or negedge rst_n) begin
    // If the reset signal (rst_n) is low, indicating a reset condition, set the registers to 0.
    if (!rst_n) begin
        sum_regs[0] <= 'd0;
        sum_regs[1] <= 'd0;
    end else begin
        // If the reset signal (rst_n) is high, update the registers with the sum of the corresponding partial products.
        sum_regs[0] <= partial_products[0];
        for (i = 1; i < size; i = i + 1) begin
            sum_regs[1] <= sum_regs[0] + partial_products[i];
        end
    end
end

// Step 5: Calculate the final product
// On the positive edge of the clock signal (clk) or the falling edge of the reset signal (rst_n), calculate the final product.
always @(posedge clk or negedge rst_n) begin
    // If the reset signal (rst_n) is low, indicating a reset condition, set the product output (mul_out) to 0.
    if (!rst_n)
        mul_out <= 'd0;
    else
        // If the reset signal (rst_n) is high, update the product output (mul_out) with the sum of registers.
        mul_out <= sum_regs[1];
end

// Step 6: Implement the pipeline registers
// (Already done in the always blocks)

endmodule
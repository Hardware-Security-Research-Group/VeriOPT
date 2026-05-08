module multi_pipe_4bit #(
    parameter size = 4
)(
    input clk,
    input rst_n,
    input [size-1:0] mul_a,
    input [size-1:0] mul_b,
    output [2*size-1:0] mul_out
);

// Step 1: Module Declaration
// The module multi_pipe_4bit is declared above with the specified input and output ports, and the parameter size is defined as 4.

// Step 2: Signal Extension
// Extend the input signals mul_a and mul_b by adding size number of zero bits at the most significant bit positions.
wire [2*size-1:0] mul_a_ext;
assign mul_a_ext = { {size{1'b0}}, mul_a };

// Step 3-4: Partial Product Generation and Calculation
// Use a generate block to perform multiplication for each bit position of the multiplier mul_b and generate the partial products.
reg [2*size-1:0] partial_products [size-1:0];
genvar i;
generate
    for (i = 0; i < size; i = i + 1) begin
        // Step 4: Partial Product Calculation
        // For each bit position i from 0 to size-1, calculate the partial product as follows:
        // - If the corresponding bit in the multiplier is 1, left-shift the multiplicand by i positions.
        // - If the corresponding bit in the multiplier is 0, set the partial product to 0.
        if (mul_b[i] == 1'b1) begin
            assign partial_products[i] = mul_a_ext << i;
        end else begin
            assign partial_products[i] = 'd0;
        end
    end
endgenerate

// Step 5: Intermediate Sum Storage
// Use registers to store the intermediate sum values.
reg [2*size-1:0] sum_reg1;
reg [2*size-1:0] sum_reg2;

// Step 6: Add Operation
// On the positive edge of the clock signal clk or the falling edge of the reset signal rst_n, perform add operations on the partial products and store the results in the registers.
always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        // Step 7: Reset Condition Handling
        // If the reset signal rst_n is low, indicating a reset condition, set the registers to 0.
        sum_reg1 <= 'd0;
        sum_reg2 <= 'd0;
    end else begin
        // Perform add operations on the partial products and store the results in the registers.
        sum_reg1 <= partial_products[0] + partial_products[1];
        sum_reg2 <= partial_products[2] + partial_products[3];
    end
end

// Step 8: Final Product Calculation
// On the positive edge of the clock signal clk or the falling edge of the reset signal rst_n, calculate the final product by summing the registers.
always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        // Step 7: Reset Condition Handling
        // If the reset signal rst_n is low, indicating a reset condition, set the product output mul_out to 0.
        mul_out <= 'd0;
    end else begin
        // Calculate the final product by summing the registers.
        mul_out <= sum_reg1 + sum_reg2;
    end
end

// Step 9: Output Assignment
// The final product is assigned to the output signal mul_out above.

endmodule
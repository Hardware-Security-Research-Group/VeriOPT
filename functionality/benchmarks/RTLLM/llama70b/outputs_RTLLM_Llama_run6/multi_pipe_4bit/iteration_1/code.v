// Module Declaration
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
// The module multi_pipe_4bit is declared with the given input and output ports, and parameter size.

// Step 2: Signal Extension
// Extend the input signals mul_a and mul_b by adding size number of zero bits at the most significant bit positions.
wire [2*size-1:0] mul_a_ext; // Extended multiplicand
wire [2*size-1:0] mul_b_ext; // Extended multiplier
assign mul_a_ext = {size{1'b0}} | {mul_a, {size{1'b0}}}; // Extend multiplicand
assign mul_b_ext = {size{1'b0}} | {mul_b, {size{1'b0}}}; // Extend multiplier

// Step 3: Partial Product Calculation
// Use a generate block to perform multiplication for each bit position of the multiplier mul_b and generate the partial products.
wire [2*size-1:0] partial_products [size-1:0]; // Partial products for each bit position

// Step 4: Partial Product Calculation for Each Bit Position
// For each bit position i from 0 to size-1, calculate the partial product as follows:
// - If the corresponding bit in the multiplier is 1, left-shift the multiplicand by i positions.
// - If the corresponding bit in the multiplier is 0, set the partial product to 0.
// FIX: Move the conditional statement inside the generate block
genvar i;
generate
    for (i = 0; i < size; i = i + 1) begin
        // Check if the corresponding bit in the multiplier is 1
        // FIX: Use the mul_b signal as a condition inside the generate block
        assign partial_products[i] = (mul_b[i]) ? (mul_a << i) : 'd0;
    end
endgenerate

// Step 5: Add of Partial Products
// Use registers to store the intermediate sum values.
reg [2*size-1:0] sum_reg1; // First intermediate sum register
reg [2*size-1:0] sum_reg2; // Second intermediate sum register

// Perform add operations on the positive edge of the clock signal or the falling edge of the reset signal
always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        // Reset condition: set the registers to 0
        sum_reg1 <= 'd0;
        sum_reg2 <= 'd0;
    end else begin
        // Update the registers with the sum of the corresponding partial products
        sum_reg1 <= partial_products[0] + partial_products[1];
        sum_reg2 <= partial_products[2] + partial_products[3];
    end
end

// Step 6: Final Product Calculation
// Calculate the final product on the positive edge of the clock signal or the falling edge of the reset signal
always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        // Reset condition: set the product output to 0
        mul_out <= 'd0;
    end else begin
        // Update the product output with the sum of registers
        mul_out <= sum_reg1 + sum_reg2;
    end
end

// Additional error checking
always @(posedge clk) begin
    if (mul_a === 'd0 && mul_b === 'd0) begin
        // Handle error condition: both inputs are 0
        mul_out <= 'd0;
    end else if (mul_a === 'd0 || mul_b === 'd0) begin
        // Handle error condition: one of the inputs is 0
        mul_out <= 'd0;
    end
end

endmodule
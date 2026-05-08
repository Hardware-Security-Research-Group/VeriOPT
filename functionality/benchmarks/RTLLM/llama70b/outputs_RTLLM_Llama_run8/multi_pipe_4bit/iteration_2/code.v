module multi_pipe_4bit #(
    parameter size = 4
)(
    input clk,
    input rst_n,
    input [size-1:0] mul_a,
    input [size-1:0] mul_b,
    output reg [2*size-1:0] mul_out // Changed from wire to reg
);

// Step 1: Module Declaration
// The module multi_pipe_4bit is declared above with the specified input and output ports, and the parameter size is defined as 4.

// Step 2: Signal Extension
// Extend the input signal mul_a by adding size number of zero bits at the most significant bit positions.
wire [2*size-1:0] mul_a_ext;
assign mul_a_ext = { {size{1'b0}}, mul_a }; // Extend mul_a by adding size number of zero bits

// Step 3-4: Partial Product Generation and Calculation
// Use a generate block to perform multiplication for each bit position of the multiplier mul_b and generate the partial products.
reg [2*size-1:0] partial_products [size-1:0];
genvar i;
generate
    for (i = 0; i < size; i = i + 1) begin
        // Fix: Move the conditional statement outside the generate block
        // and use a ternary operator to assign the partial product
        assign partial_products[i] = (mul_b[i] == 1'b1) ? (mul_a_ext << i) : 'd0; // Calculate partial product
    end
endgenerate

// Step 5: Intermediate Sum Storage
// Use registers to store the intermediate sum values.
reg [2*size-1:0] sum_reg1;
reg [2*size-1:0] sum_reg2;
reg [2*size-1:0] sum_reg3; // Added an extra register to store the final sum

// Step 6: Add Operation
// On the positive edge of the clock signal clk or the falling edge of the reset signal rst_n, perform add operations on the partial products and store the results in the registers.
always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        // Step 7: Reset Condition Handling
        // If the reset signal rst_n is low, indicating a reset condition, set the registers to 0.
        sum_reg1 <= 'd0; // Reset sum_reg1
        sum_reg2 <= 'd0; // Reset sum_reg2
        sum_reg3 <= 'd0; // Reset sum_reg3
    end else begin
        // Perform add operations on the partial products and store the results in the registers.
        sum_reg1 <= partial_products[0] + partial_products[1]; // Sum of partial products 0 and 1
        sum_reg2 <= partial_products[2] + partial_products[3]; // Sum of partial products 2 and 3
        sum_reg3 <= sum_reg1 + sum_reg2; // Final sum of all partial products
    end
end

// Step 8: Final Product Calculation
// On the positive edge of the clock signal clk or the falling edge of the reset signal rst_n, calculate the final product by summing the registers.
always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        // Step 7: Reset Condition Handling
        // If the reset signal rst_n is low, indicating a reset condition, set the product output mul_out to 0.
        mul_out <= 'd0; // Reset mul_out
    end else begin
        // Fix: Changed mul_out from wire to reg to allow assignment
        // Calculate the final product by summing the registers.
        mul_out <= sum_reg3; // Assign final sum to mul_out
    end
end

// Step 9: Output Assignment
// The final product is assigned to the output signal mul_out above.

endmodule
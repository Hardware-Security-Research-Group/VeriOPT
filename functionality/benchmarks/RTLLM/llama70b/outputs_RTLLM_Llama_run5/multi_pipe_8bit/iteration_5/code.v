// Step 1: Input Control
// Declare the input enable signal, mul_en_in, and the output enable signal, mul_en_out.
// Create a register, mul_en_out_reg, to store the sampled input enable signal on the positive edge of the clock signal.
// Derive the output enable signal, mul_en_out, from the most significant bit of mul_en_out_reg.
module multi_pipe_8bit (
    input clk,
    input rst_n,
    input mul_en_in,
    input [7:0] mul_a,
    input [7:0] mul_b,
    output mul_en_out,
    output [15:0] mul_out
);

reg mul_en_out_reg; // Register to store the sampled input enable signal
always @(posedge clk or negedge rst_n) begin // Step 1: Input Control
    if (~rst_n) begin
        mul_en_out_reg <= 1'b0; // Reset the register on negative edge of rst_n
    end else begin
        mul_en_out_reg <= mul_en_in; // Sample the input enable signal on positive edge of clk
    end
end

// Step 2: Input Registers
// Declare the input multiplicand and multiplier registers, mul_a_reg and mul_b_reg, respectively.
// Sample the input values and store them in the corresponding registers on the positive edge of the clock signal.
// Update the registers only when the input enable signal is active.
reg [7:0] mul_a_reg; // Register to store the input multiplicand
reg [7:0] mul_b_reg; // Register to store the input multiplier
always @(posedge clk or negedge rst_n) begin // Step 2: Input Registers
    if (~rst_n) begin
        mul_a_reg <= 8'd0; // Reset the register on negative edge of rst_n
        mul_b_reg <= 8'd0; // Reset the register on negative edge of rst_n
    end else if (mul_en_in) begin
        mul_a_reg <= mul_a; // Sample the input multiplicand on positive edge of clk
        mul_b_reg <= mul_b; // Sample the input multiplier on positive edge of clk
    end
end

// Step 3: Partial Product Generation
// Declare a set of registers, temp, to store the partial products.
// Perform bitwise operations between the multiplicand and the individual bits of the multiplier using conditional assignments.
// Store the partial products in the temp registers.
// FIX: Changed temp from wire to reg to allow non-blocking assignment
reg [15:0] temp [7:0]; // Registers to store the partial products
always @(posedge clk) begin // Step 3: Partial Product Generation
    for (int i = 0; i < 8; i++) begin
        // FIX: Used blocking assignment (=) instead of non-blocking assignment (<=)
        temp[i] = (mul_a_reg << i) & (mul_b_reg[i]? 16'd1 : 16'd0); // Perform bitwise operations
    end
end

// Step 4: Partial Sum Calculation
// Declare a register, sum_reg, to store the intermediate sum value.
// Perform addition operations on the partial products to calculate the partial sum.
// Update the sum_reg register on the positive edge of the clock signal.
reg [15:0] sum_reg; // Register to store the intermediate sum value
always @(posedge clk) begin // Step 4: Partial Sum Calculation
    sum_reg = 0; // Initialize sum_reg to 0
    for (int i = 0; i < 8; i++) begin
        sum_reg = sum_reg + temp[i]; // Accumulate the sum
    end
end

// Step 5: Final Product Calculation
// Declare a register, mul_out_reg, to store the accumulated sum.
// Sum up all the partial sums to obtain the final product.
// Update the mul_out_reg register on the positive edge of the clock signal.
reg [15:0] mul_out_reg; // Register to store the accumulated sum
always @(posedge clk) begin // Step 5: Final Product Calculation
    mul_out_reg = sum_reg; // Assign the final product to mul_out_reg
end

// Step 6: Output Assignment
// Assign the output product value, mul_out, based on the output enable signal and the value in mul_out_reg.
// If the output enable signal is active, assign the value in mul_out_reg to mul_out. Otherwise, set mul_out to 0.
// FIX: Added a new register final_product to store the final product
reg [15:0] final_product; // New register to store the final product
reg start; // New register to track the start of the multiplication
always @(posedge clk) begin // Step 6: Output Assignment
    if (mul_en_in) begin
        start <= 1'b1; // Set the start signal to 1
        final_product <= 0; // Reset the final product to 0
    end else if (final_product == 0 && start == 1'b1) begin
        final_product <= mul_out_reg; // Update the final product register
        start <= 1'b0; // Reset the start signal to 0
    end else begin
        final_product <= final_product; // Hold the final product value
    end
end
assign mul_en_out = (final_product!= 0)? 1'b1 : 1'b0; // Assign the output enable signal
assign mul_out = final_product; // Assign the final product to the mul_out signal

endmodule
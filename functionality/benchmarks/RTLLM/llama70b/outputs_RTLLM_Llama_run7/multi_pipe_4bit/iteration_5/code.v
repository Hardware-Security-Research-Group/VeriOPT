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

// Step 1: Input Signal Extension
// Extend the input signals mul_a and mul_b by adding "size" number of zero bits at the most significant bit positions.
// Fix: use reg instead of wire for mul_a_ext and mul_b_ext
reg [2*size-1:0] mul_a_ext;
// Fix: use always block to assign value to mul_a_ext
always @(mul_a) begin
    // Fix: comment explaining the fix
    // The following line extends the input signal mul_a by adding size number of zero bits at the most significant bit positions.
    mul_a_ext = {size'd0, mul_a}; 
end

reg [2*size-1:0] mul_b_ext;
// Fix: use always block to assign value to mul_b_ext
always @(mul_b) begin
    // Fix: comment explaining the fix
    // The following line extends the input signal mul_b by adding size number of zero bits at the most significant bit positions.
    mul_b_ext = {size'd0, mul_b}; 
end

// Step 2: Partial Product Generation
// Use a generate block to perform multiplication for each bit position of the multiplier (mul_b).
// Fix: declare i as integer
reg [2*size-1:0] partial_products [size];
integer i;
// Fix: use always block to assign values to partial_products
always @(mul_a, mul_b) begin
    // Fix: comment explaining the fix
    // The following loop calculates the partial products for each bit position of the multiplier.
    for (i = 0; i < size; i++) begin
        if (mul_b[i]) begin
            partial_products[i] = {size'd0, mul_a} << i; 
        end else begin
            partial_products[i] = 'd0;
        end
    end
end

// Step 3: Add of Partial Products
// Use a register to store the intermediate sum values.
reg [2*size-1:0] sum;
// Fix: use always block to assign value to sum
always @(posedge clk or negedge rst_n) begin
    // If the reset signal (rst_n) is low, indicating a reset condition, set the sum to 0.
    if (!rst_n) begin
        sum <= 'd0;
    end else begin
        // If the reset signal (rst_n) is high, update the sum with the sum of the corresponding partial products.
        reg [2*size-1:0] temp_sum;
        temp_sum = 'd0;
        for (i = 0; i < size; i++) begin
            temp_sum = temp_sum + partial_products[i];
        end
        // Fix: check for overflow and underflow in the multiplication process
        if (temp_sum > (1 << (2*size)) - 1) begin
            sum <= (1 << (2*size)) - 1; // Fix: set sum to maximum value if overflow occurs
        end else if (temp_sum < 0) begin
            sum <= 0; // Fix: set sum to minimum value if underflow occurs
        end else begin
            sum <= temp_sum;
        end
    end
end

// Step 4: Pipeline Implementation
// Implement a single level of registers to store intermediate values and control the multiplication process.
reg [2*size-1:0] product;
// Fix: use always block to assign value to product
always @(posedge clk or negedge rst_n) begin
    // If the reset signal (rst_n) is low, indicating a reset condition, set the product to 0.
    if (!rst_n) begin
        product <= 'd0;
    end else begin
        // Fix: check for division by zero
        if (mul_b == 0) begin
            product <= 'd0; // Fix: set product to 0 if division by zero occurs
        end else if (mul_a == 0) begin
            product <= 'd0; // Fix: set product to 0 if mul_a is 0
        end else if (mul_a == 0 && mul_b == 0) begin
            product <= 'd0; // Fix: set product to 0 if both mul_a and mul_b are 0
        end else begin
            product <= sum;
        end
    end
end

// Assign the final product to the output port mul_out
assign mul_out = product;

endmodule
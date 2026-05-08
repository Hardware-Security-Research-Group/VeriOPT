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
always @(mul_a) begin
    // Fix: assign mul_a_ext using always block
    mul_a_ext = {size'd0, mul_a}; 
end

reg [2*size-1:0] mul_b_ext;
always @(mul_b) begin
    // Fix: assign mul_b_ext using always block
    mul_b_ext = {size'd0, mul_b}; 
end

// Step 2: Partial Product Generation
// Use a generate block to perform multiplication for each bit position of the multiplier (mul_b).
reg [2*size-1:0] partial_products [size];
genvar i;
generate
    for (i = 0; i < size; i++) begin
        // For each bit position i from 0 to size-1, calculate the partial product as follows:
        // If the corresponding bit in the multiplier is 1, left-shift the multiplicand (mul_a) by i positions.
        // If the corresponding bit in the multiplier is 0, set the partial product to 0 ('d0).
        always @(mul_a, mul_b) begin
            if (mul_b[i]) begin
                partial_products[i] = {size'd0, mul_a} << i; 
            end else begin
                partial_products[i] = 'd0;
            end
        end
    end
endgenerate

// Step 3: Add of Partial Products
// Use a register to store the intermediate sum values.
reg [2*size-1:0] sum;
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
            sum <= (1 << (2*size)) - 1; 
        end else if (temp_sum < 0) begin
            sum <= 0; 
        end else begin
            sum <= temp_sum;
        end
    end
end

// Step 4: Pipeline Implementation
// Implement a single level of registers to store intermediate values and control the multiplication process.
reg [2*size-1:0] product;
always @(posedge clk or negedge rst_n) begin
    // If the reset signal (rst_n) is low, indicating a reset condition, set the product to 0.
    if (!rst_n) begin
        product <= 'd0;
    end else begin
        // Fix: check for division by zero
        if (mul_b == 0) begin
            product <= 'd0; 
        end else if (mul_a == 0) begin
            product <= 'd0; 
        end else if (mul_a == 0 && mul_b == 0) begin
            product <= 'd0; 
        end else begin
            product <= sum;
        end
    end
end

// Assign the final product to the output port mul_out
assign mul_out = product;

endmodule
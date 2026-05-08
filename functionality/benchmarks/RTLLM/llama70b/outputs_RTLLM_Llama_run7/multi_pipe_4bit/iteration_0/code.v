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
// Declare the module multi_pipe_4bit with input and output ports as specified in the problem statement.

// Step 2: Input Signal Extension
// Extend the input signals mul_a and mul_b by adding "size" number of zero bits at the most significant bit positions.
wire [2*size-1:0] mul_a_ext;
assign mul_a_ext = {size'd0, mul_a}; // Extend mul_a by adding size number of zero bits
wire [2*size-1:0] mul_b_ext;
assign mul_b_ext = {size'd0, mul_b}; // Extend mul_b by adding size number of zero bits

// Step 3: Partial Product Generation
// Use a generate block to perform multiplication for each bit position of the multiplier (mul_b).
reg [2*size-1:0] partial_products [size];
genvar i;
generate
    for (i = 0; i < size; i++) begin
        // For each bit position i from 0 to size-1, calculate the partial product as follows:
        // If the corresponding bit in the multiplier is 1, left-shift the multiplicand (mul_a) by i positions.
        // If the corresponding bit in the multiplier is 0, set the partial product to 0 ('d0).
        if (mul_b_ext[i]) begin
            partial_products[i] = mul_a_ext << i;
        end else begin
            partial_products[i] = 'd0;
        end
    end
endgenerate

// Step 4: Add of Partial Products
// Use registers to store the intermediate sum values.
reg [2*size-1:0] sum;
always @(posedge clk or negedge rst_n) begin
    // If the reset signal (rst_n) is low, indicating a reset condition, set the registers to 0.
    if (!rst_n) begin
        sum <= 'd0;
    end else begin
        // If the reset signal (rst_n) is high, update the registers with the sum of the corresponding partial products.
        reg [2*size-1:0] temp_sum;
        temp_sum = 'd0;
        for (i = 0; i < size; i++) begin
            temp_sum = temp_sum + partial_products[i];
        end
        sum <= temp_sum;
    end
end

// Step 5: Final Product Calculation
// On the positive edge of the clock signal (clk) or the falling edge of the reset signal (rst_n), calculate the final product.
reg [2*size-1:0] product;
always @(posedge clk or negedge rst_n) begin
    // If the reset signal (rst_n) is low, indicating a reset condition, set the product output (mul_out) to 0.
    if (!rst_n) begin
        product <= 'd0;
    end else begin
        // If the reset signal (rst_n) is high, update the product output (mul_out) with the sum of registers.
        product <= sum;
    end
end

// Step 6: Pipeline Implementation
// Implement two levels of registers to store intermediate values and control the multiplication process.
reg [2*size-1:0] pipe_reg1;
reg [2*size-1:0] pipe_reg2;
always @(posedge clk or negedge rst_n) begin
    // If the reset signal (rst_n) is low, indicating a reset condition, set the pipeline registers to 0.
    if (!rst_n) begin
        pipe_reg1 <= 'd0;
        pipe_reg2 <= 'd0;
    end else begin
        // If the reset signal (rst_n) is high, update the pipeline registers with the product.
        pipe_reg1 <= product;
        pipe_reg2 <= pipe_reg1;
    end
end

// Assign the final product to the output port mul_out
assign mul_out = pipe_reg2;

endmodule
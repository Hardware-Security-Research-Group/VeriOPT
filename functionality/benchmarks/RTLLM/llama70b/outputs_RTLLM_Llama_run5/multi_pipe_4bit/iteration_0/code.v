module multi_pipe_4bit #(
    parameter size = 4
) (
    input clk,
    input rst_n,
    input [size-1:0] mul_a,
    input [size-1:0] mul_b,
    output [2*size-1:0] mul_out
);

// Step 1: Define the module and parameters
// The module is defined above, and the parameter size is set to 4

// Step 2: Extend the input signals
// Extend the input signals mul_a and mul_b by adding size number of zero bits at the most significant bit positions
wire [2*size-1:0] mul_a_ext;
assign mul_a_ext = { {(size){1'b0}}, mul_a };

// Step 3: Generate partial products
// Use a generate block to perform multiplication for each bit position of the multiplier mul_b
wire [2*size-1:0] partial_product [size-1:0];
genvar i;
generate
    for (i = 0; i < size; i++) begin
        // For each bit position i from 0 to size-1, calculate the partial product as follows:
        // If the corresponding bit in the multiplier is 1, left-shift the multiplicand mul_a by i positions
        // If the corresponding bit in the multiplier is 0, set the partial product to 0 ('d0)
        if (mul_b[i]) begin
            assign partial_product[i] = mul_a_ext << i;
        end else begin
            assign partial_product[i] = 'd0;
        end
    end
endgenerate

// Step 4: Add partial products
// Use registers to store the intermediate sum values
reg [2*size-1:0] sum;
always @(posedge clk or negedge rst_n) begin
    // If the reset signal rst_n is low, indicating a reset condition, set the registers to 0
    if (!rst_n) begin
        sum <= 'd0;
    end else begin
        // If the reset signal rst_n is high, update the registers with the sum of the corresponding partial products
        sum <= sum + partial_product[0];
        for (i = 1; i < size; i++) begin
            sum <= sum + partial_product[i];
        end
    end
end

// Step 5: Calculate the final product
// On the positive edge of the clock signal clk or the falling edge of the reset signal rst_n, calculate the final product
reg [2*size-1:0] product;
always @(posedge clk or negedge rst_n) begin
    // If the reset signal rst_n is low, indicating a reset condition, set the product output mul_out to 0
    if (!rst_n) begin
        product <= 'd0;
    end else begin
        // If the reset signal rst_n is high, update the product output mul_out with the sum of the registers
        product <= sum;
    end
end

// Step 6: Implement the pipeline
// Use two levels of registers to store intermediate values and control the multiplication process
reg [2*size-1:0] pipeline_reg1;
reg [2*size-1:0] pipeline_reg2;
always @(posedge clk or negedge rst_n) begin
    // If the reset signal rst_n is low, indicating a reset condition, set the registers to 0
    if (!rst_n) begin
        pipeline_reg1 <= 'd0;
        pipeline_reg2 <= 'd0;
    end else begin
        // Connect the registers to form a pipeline, where the output of one register is the input to the next register
        pipeline_reg1 <= product;
        pipeline_reg2 <= pipeline_reg1;
    end
end

// Output the final product
assign mul_out = pipeline_reg2;

endmodule
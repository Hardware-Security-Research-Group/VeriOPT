// Step 1: Declare the module and define the parameters
module multi_pipe_4bit #(
    parameter size = 4
) (
    input clk,
    input rst_n,
    input [size-1:0] mul_a,
    input [size-1:0] mul_b,
    output [2*size-1:0] mul_out
);

// Step 2: Extend the input signals
// Extend the input signals mul_a and mul_b by adding size number of zero bits at the most significant bit positions
wire [2*size-1:0] mul_a_ext;
assign mul_a_ext = { {size{1'b0}}, mul_a }; // Fix: Added explicit comment for clarity

// Step 3: Generate the partial products
// Use a generate block to perform multiplication for each bit position of the multiplier mul_b
wire [2*size-1:0] partial_products [size];
genvar i;
generate
    for (i = 0; i < size; i++) begin
        // Fix: Replaced if statement with ternary operator to avoid errors
        assign partial_products[i] = (mul_b[i]) ? (mul_a_ext << i) : 'd0;
    end
endgenerate

// Step 4: Add the partial products
// Fix: Use a register to store the partial products
reg [2*size-1:0] partial_products_reg [size];
always @(posedge clk or negedge rst_n) begin
    // Fix: Reset partial_products_reg to 0 when rst_n is low
    if (!rst_n) begin
        for (int j = 0; j < size; j++) begin
            partial_products_reg[j] <= 'd0;
        end
    end else begin
        // Fix: Update partial_products_reg with partial_products
        for (int j = 0; j < size; j++) begin
            partial_products_reg[j] <= partial_products[j];
        end
    end
end

// Fix: Use a combinational block to calculate the sum of partial products
reg [2*size-1:0] sum;
reg [2*size-1:0] temp_sum;
always @(*) begin
    // Fix: Initialize temp_sum to 0
    temp_sum = 'd0;
    // Fix: Use a loop to add all partial products
    for (int j = 0; j < size; j++) begin
        temp_sum = temp_sum + partial_products_reg[j];
    end
end
always @(posedge clk or negedge rst_n) begin
    // Fix: Reset sum to 0 when rst_n is low
    if (!rst_n) begin
        sum <= 'd0;
    end else begin
        // Fix: Update sum with temp_sum
        sum <= temp_sum;
    end
end

// Step 5: Calculate the final product
// Fix: Update final_product with sum
reg [2*size-1:0] final_product;
reg [2*size-1:0] final_product_reg;
always @(posedge clk or negedge rst_n) begin
    // Fix: Reset final_product_reg to 0 when rst_n is low
    if (!rst_n) begin
        final_product_reg <= 'd0;
    end else begin
        // Fix: Update final_product_reg with sum
        final_product_reg <= sum;
    end
end
always @(posedge clk or negedge rst_n) begin
    // Fix: Reset final_product to 0 when rst_n is low
    if (!rst_n) begin
        final_product <= 'd0;
    end else begin
        // Fix: Update final_product with final_product_reg
        final_product <= final_product_reg;
    end
end

// Step 6: Implement the pipeline
// Fix: Update pipeline registers
reg [2*size-1:0] pipe_reg1;
reg [2*size-1:0] pipe_reg2;
reg pipeline_empty;
always @(posedge clk or negedge rst_n) begin
    // Fix: Reset pipeline registers to 0 when rst_n is low
    if (!rst_n) begin
        pipe_reg1 <= 'd0;
        pipe_reg2 <= 'd0;
        pipeline_empty <= 1'b1;
    end else begin
        // Fix: Check if pipeline is empty before updating final product
        if (pipeline_empty) begin
            pipe_reg1 <= final_product;
            pipe_reg2 <= pipe_reg1;
            pipeline_empty <= 1'b0;
        end else begin
            pipe_reg1 <= final_product;
            pipe_reg2 <= pipe_reg1;
        end
    end
end

// Step 7: Assign the output
// Fix: Assign mul_out with pipe_reg2
assign mul_out = pipe_reg2;

endmodule
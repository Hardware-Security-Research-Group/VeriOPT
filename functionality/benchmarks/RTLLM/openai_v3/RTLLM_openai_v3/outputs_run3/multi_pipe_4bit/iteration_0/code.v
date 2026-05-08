module multi_pipe_4bit #(parameter size = 4)(
    input clk,
    input rst_n,
    input [size-1:0] mul_a,
    input [size-1:0] mul_b,
    output reg [2*size-1:0] mul_out
);

    // Step 1: Declare internal registers for partial products and sum
    reg [2*size-1:0] partial_products[size-1:0]; // Array for partial products
    reg [2*size-1:0] sum_reg; // Register for the intermediate sum of partial products
    reg [2*size-1:0] mul_out_reg; // Register for the final product output

    // Step 2: Generate Partial Products
    integer i;
    always @(*) begin
        for (i = 0; i < size; i = i + 1) begin
            // If the corresponding bit in mul_b is 1, left-shift mul_a by i positions
            if (mul_b[i])
                partial_products[i] = mul_a << i;
            else
                partial_products[i] = 0; // If the bit in mul_b is 0, set partial product to 0
        end
    end

    // Step 3: Add Partial Products
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Step 4a: Reset condition - set sum_reg to 0
            sum_reg <= 0;
        end else begin
            // Step 4b: Add all partial products to form the sum
            sum_reg <= partial_products[0] + partial_products[1] + 
                       partial_products[2] + partial_products[3];
        end
    end

    // Step 5: Calculate Final Product
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Step 6a: Reset condition - set mul_out_reg to 0
            mul_out_reg <= 0;
        end else begin
            // Step 6b: Update mul_out_reg with the value of sum_reg
            mul_out_reg <= sum_reg;
        end
    end

    // Step 7: Assign Output
    always @(*) begin
        mul_out = mul_out_reg; // Assign final product to output
    end

endmodule
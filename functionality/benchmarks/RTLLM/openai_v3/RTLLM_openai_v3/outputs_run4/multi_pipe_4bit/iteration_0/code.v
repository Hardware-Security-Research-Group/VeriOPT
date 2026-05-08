module multi_pipe_4bit #(parameter size = 4)(
    input clk,
    input rst_n,
    input [size-1:0] mul_a,
    input [size-1:0] mul_b,
    output reg [2*size-1:0] mul_out
);

    // Parameter and register declarations
    // Step 2: Input extension and register storage
    reg [size-1:0] mul_a_reg, mul_b_reg;
    reg [2*size-1:0] partial_products[size-1:0];
    reg [2*size-1:0] sum_reg1, sum_reg2;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset registers
            mul_a_reg <= 0;
            mul_b_reg <= 0;
        end else begin
            // Store input values into registers
            mul_a_reg <= mul_a;
            mul_b_reg <= mul_b;
        end
    end

    // Step 3: Partial Product Calculation
    genvar i;
    generate
        for (i = 0; i < size; i = i + 1) begin : generate_partial_products
            always @(*) begin
                if (mul_b_reg[i])
                    partial_products[i] = mul_a_reg << i; // Calculate partial product
                else
                    partial_products[i] = 0; // Set partial product to 0 if mul_b_reg[i] is 0
            end
        end
    endgenerate

    // Step 4: Intermediate Sum Calculation (Pipeline Stage 1)
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sum_reg1 <= 0; // Reset sum register
        end else begin
            // Sum the first half of the partial products
            sum_reg1 <= partial_products[0] + partial_products[1] + 
                        partial_products[2] + partial_products[3];
        end
    end

    // Step 5: Intermediate Sum Calculation (Pipeline Stage 2)
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sum_reg2 <= 0; // Reset sum register
        end else begin
            // Sum the result from sum_reg1 and the second half of the partial products
            sum_reg2 <= sum_reg1 + partial_products[4] + partial_products[5] +
                        partial_products[6] + partial_products[7];
        end
    end

    // Step 6: Final Product Calculation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_out <= 0; // Reset product output
        end else begin
            // Update product output with the final sum
            mul_out <= sum_reg2;
        end
    end

endmodule
module multi_pipe_4bit #(parameter size = 4)(
    input clk,
    input rst_n,
    input [size-1:0] mul_a,
    input [size-1:0] mul_b,
    output reg [2*size-1:0] mul_out
);

    // Parameter and register declarations
    // Fix: Store input values into registers
    reg [size-1:0] mul_a_reg, mul_b_reg;
    reg [2*size-1:0] partial_products[size-1:0];
    reg [2*size-1:0] sum_reg1, sum_reg2;

    // Fix: Latch inputs into registers on clock and reset
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Fix: Reset registers
            mul_a_reg <= 0;
            mul_b_reg <= 0;
        end else begin
            // Fix: Store input values into registers
            mul_a_reg <= mul_a;
            mul_b_reg <= mul_b;
        end
    end

    // Step 3: Partial Product Calculation
    // Fix: Generate partial products only for size range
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
            // Fix: Sum the first two partial products
            sum_reg1 <= partial_products[0] + partial_products[1];
        end
    end

    // Step 5: Intermediate Sum Calculation (Pipeline Stage 2)
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sum_reg2 <= 0; // Reset sum register
        end else begin
            // Fix: Sum the result from sum_reg1 and the remaining partial products
            sum_reg2 <= sum_reg1 + partial_products[2] + partial_products[3];
        end
    end

    // Step 6: Final Product Calculation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_out <= 0; // Reset product output
        end else begin
            // Fix: Update product output with the final sum
            mul_out <= sum_reg2;
        end
    end

endmodule
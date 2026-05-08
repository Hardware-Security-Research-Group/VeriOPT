`timescale 1ns/1ns

module multi_pipe_4bit #(
    parameter size = 4
)(
    input wire clk,
    input wire rst_n,
    input wire [size-1:0] mul_a,
    input wire [size-1:0] mul_b,
    output reg [2*size-1:0] mul_out
);

    // Step 1: Module Declaration
    // - Declares the module with input and output ports as specified.
    
    // Step 2: Extend Input Signals
    // - No explicit extension needed, as operations will handle the extension implicitly.

    // Step 3: Generate Partial Products
    // - Array to store partial products.
    wire [2*size-1:0] partial_product[size-1:0];
    
    // Step 4: Intermediate Addition
    // - Registers to store intermediate sums.
    reg [2*size-1:0] intermediate_sum1;
    reg [2*size-1:0] intermediate_sum2;

    // Generate block for partial products
    generate
        genvar i;
        for (i = 0; i < size; i = i + 1) begin : gen_partial_product
            // - For each bit position i, calculate partial product.
            assign partial_product[i] = (mul_b[i]) ? (mul_a << i) : 'd0;
        end
    endgenerate

    // Step 4: Intermediate Addition on clock edge
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // - Reset condition: Set intermediate sums to 0.
            intermediate_sum1 <= 'd0;
            intermediate_sum2 <= 'd0;
        end else begin
            // - Add partial products into intermediate_sum1.
            intermediate_sum1 <= partial_product[0] + partial_product[1] + 
                                 partial_product[2] + partial_product[3];
            // - Pipeline to intermediate_sum2.
            intermediate_sum2 <= intermediate_sum1;
        end
    end

    // Step 5: Final Product Calculation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // - Reset condition: Set mul_out to 0.
            mul_out <= 'd0;
        end else begin
            // - Update mul_out with the final sum from intermediate_sum2.
            mul_out <= intermediate_sum2;
        end
    end

endmodule
module multi_pipe_4bit #(
    parameter size = 4
)(
    input clk,                      // Clock signal
    input rst_n,                    // Active-low reset signal
    input [size-1:0] mul_a,         // Multiplicand input
    input [size-1:0] mul_b,         // Multiplier input
    output reg [2*size-1:0] mul_out // Product output
);

    // Declare registers to store partial products
    reg [2*size-1:0] partial_products[size-1:0];

    // Register to accumulate intermediate sum
    reg [2*size-1:0] intermediate_sum;

    // Generate partial products and accumulate them
    integer i;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition: Set intermediate sum and output to 0
            intermediate_sum <= 0;
            mul_out <= 0;
        end else begin
            // Initialize intermediate_sum to 0 at every clock cycle
            intermediate_sum <= 0;
            // Iterate over each bit of the multiplier
            for (i = 0; i < size; i = i + 1) begin
                // Step 5: Calculate partial products
                if (mul_b[i])
                    partial_products[i] = mul_a << i; // Left shift multiplicand by i if bit is 1
                else
                    partial_products[i] = 0;          // Partial product is 0 if bit is 0
                
                // Accumulate partial products into intermediate sum
                intermediate_sum = intermediate_sum + partial_products[i];
            end
            // Step 6: Update the final product output
            mul_out <= intermediate_sum;
        end
    end

endmodule
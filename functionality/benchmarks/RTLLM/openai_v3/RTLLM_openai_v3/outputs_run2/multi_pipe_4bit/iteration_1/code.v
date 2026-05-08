module multi_pipe_4bit #(
    parameter size = 4
)(
    input clk,                      // Clock signal
    input rst_n,                    // Active-low reset signal
    input [size-1:0] mul_a,         // Multiplicand input
    input [size-1:0] mul_b,         // Multiplier input
    output reg [2*size-1:0] mul_out // Product output
);

    // Register to store partial products
    reg [2*size-1:0] partial_product;
    
    // Pipeline registers to hold intermediate values
    reg [2*size-1:0] stage1_reg, stage2_reg; 

    integer i;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition: Set all registers to 0
            partial_product <= 0;
            stage1_reg <= 0; // Reset the first stage register
            stage2_reg <= 0; // Reset the second stage register
            mul_out <= 0;
        end else begin
            // Initialize partial_product to 0 at every clock cycle
            partial_product <= 0;

            // Iterate over each bit of the multiplier
            for (i = 0; i < size; i = i + 1) begin
                // Calculate partial products
                if (mul_b[i]) begin
                    partial_product = partial_product + (mul_a << i); // Left shift multiplicand by i if bit is 1
                end
            end

            // Fix: Introduced pipeline stage 1
            stage1_reg <= partial_product;

            // Fix: Introduced pipeline stage 2
            stage2_reg <= stage1_reg;

            // Fix: Output the final product after two pipeline stages
            mul_out <= stage2_reg;
        end
    end

endmodule
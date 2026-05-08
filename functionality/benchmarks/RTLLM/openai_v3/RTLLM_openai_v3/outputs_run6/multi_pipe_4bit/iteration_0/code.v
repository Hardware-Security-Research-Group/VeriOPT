module multi_pipe_4bit #(parameter size = 4)(
    input clk,               // Clock signal
    input rst_n,             // Active-low reset signal
    input [size-1:0] mul_a,  // Multiplicand input
    input [size-1:0] mul_b,  // Multiplier input
    output reg [2*size-1:0] mul_out // Product output
);

    // Step 2: Extend Input Signals
    // Extend `mul_a` and `mul_b` to 2*size bits for alignment
    wire [2*size-1:0] mul_a_ext = { {size{1'b0}}, mul_a };
    wire [2*size-1:0] mul_b_ext = { {size{1'b0}}, mul_b };

    // Step 3: Declare Internal Registers
    // Registers to hold intermediate sum values
    reg [2*size-1:0] partial_sum [0:size-1];

    // Step 4: Partial Product Generation
    // Generate block to create partial products
    genvar i;
    generate
        for (i = 0; i < size; i = i + 1) begin : partial_product_gen
            always @(*) begin
                if (mul_b_ext[i])
                    partial_sum[i] = mul_a_ext << i; // Left shift `mul_a_ext` by `i` positions
                else
                    partial_sum[i] = {2*size{1'b0}}; // Set partial product to 0 if bit is 0
            end
        end
    endgenerate

    // Step 5: Add Partial Products
    reg [2*size-1:0] sum_reg; // Register to hold the accumulated sum
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition
            sum_reg <= {2*size{1'b0}}; // Reset sum to 0
        end else begin
            // Add the partial products
            sum_reg <= partial_sum[0] + partial_sum[1] + partial_sum[2] + partial_sum[3];
        end
    end

    // Step 6: Calculate Final Product
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition
            mul_out <= {2*size{1'b0}}; // Reset output to 0
        end else begin
            // Update output with the final sum
            mul_out <= sum_reg; 
        end
    end

endmodule
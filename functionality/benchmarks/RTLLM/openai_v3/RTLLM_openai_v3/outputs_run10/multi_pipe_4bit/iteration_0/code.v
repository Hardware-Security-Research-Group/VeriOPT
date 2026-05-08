module multi_pipe_4bit #(parameter size = 4) (
    input clk,                   // Clock signal
    input rst_n,                 // Active-low reset signal
    input [size-1:0] mul_a,      // Multiplicand
    input [size-1:0] mul_b,      // Multiplier
    output reg [2*size-1:0] mul_out  // Product output
);

    // Step 2: Input Extension
    // Extend the input signals by appending zeros at the MSB positions
    wire [2*size-1:0] ext_mul_a, ext_mul_b;
    assign ext_mul_a = { {size{1'b0}}, mul_a }; // Zero-extend mul_a
    assign ext_mul_b = { {size{1'b0}}, mul_b }; // Zero-extend mul_b

    // Step 3: Generate Partial Products
    // Register array to store partial products
    reg [2*size-1:0] partial_product[size-1:0];

    integer i;
    always @(*) begin
        for (i = 0; i < size; i = i + 1) begin
            if (ext_mul_b[i] == 1'b1) begin
                partial_product[i] = ext_mul_a << i; // Shift left by i positions
            end else begin
                partial_product[i] = 0; // Set to zero if bit is 0
            end
        end
    end

    // Step 4: Intermediate Sum Calculation
    // Registers to store intermediate sums
    reg [2*size-1:0] sum0, sum1;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sum0 <= 0; // Reset condition
            sum1 <= 0; // Reset condition
        end else begin
            // Calculate intermediate sums
            sum0 <= partial_product[0] + partial_product[1];
            sum1 <= partial_product[2] + partial_product[3];
        end
    end

    // Step 5: Final Product Calculation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_out <= 0; // Reset condition
        end else begin
            // Calculate final product by adding intermediate sums
            mul_out <= sum0 + sum1;
        end
    end

endmodule
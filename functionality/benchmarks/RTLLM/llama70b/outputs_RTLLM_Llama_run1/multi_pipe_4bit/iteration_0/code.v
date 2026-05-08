module multi_pipe_4bit #(
    parameter size = 4
)(
    input clk,
    input rst_n,
    input [size-1:0] mul_a,
    input [size-1:0] mul_b,
    output [2*size-1:0] mul_out
);

// Step 1: Module Declaration and Parameter Definition
// (Already done in the module declaration above)

// Step 2: Input Signal Extension
wire [2*size-1:0] mul_a_ext;
assign mul_a_ext = { {size{1'b0}}, mul_a };

wire [2*size-1:0] mul_b_ext;
assign mul_b_ext = { {size{1'b0}}, mul_b };

// Step 3: Partial Product Generation
reg [2*size-1:0] partial_product [0:size-1];
always @(mul_a_ext or mul_b_ext) begin
    for (int i = 0; i < size; i++) begin
        // If the corresponding bit in the multiplier is 1, left-shift the multiplicand by i positions
        if (mul_b_ext[i]) begin
            partial_product[i] = mul_a_ext << i;
        // If the corresponding bit in the multiplier is 0, set the partial product to 0 ('d0)
        end else begin
            partial_product[i] = 'd0;
        end
    end
end

// Step 4: Add of Partial Products
reg [2*size-1:0] sum;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // If the reset signal is low, indicating a reset condition, set the sum to 0
        sum <= 'd0;
    end else begin
        // Initialize sum to 0
        reg [2*size-1:0] temp_sum;
        temp_sum = 'd0;
        // Add the partial products
        for (int i = 0; i < size; i++) begin
            temp_sum = temp_sum + partial_product[i];
        end
        sum <= temp_sum;
    end
end

// Step 5: Final Product Calculation
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // If the reset signal is low, indicating a reset condition, set the product output to 0
        mul_out <= 'd0;
    end else begin
        // Update the product output with the sum
        mul_out <= sum;
    end
end

endmodule
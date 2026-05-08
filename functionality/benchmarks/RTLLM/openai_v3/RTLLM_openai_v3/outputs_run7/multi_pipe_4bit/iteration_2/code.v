`timescale 1ns/1ns

module multi_pipe_4bit #(parameter size = 4) (
    input clk,
    input rst_n,
    input [size-1:0] mul_a,
    input [size-1:0] mul_b,
    output reg [2*size-1:0] mul_out
);

    // Step 2: Extend input signals by adding "size" number of zeros
    wire [2*size-1:0] a_ext = {mul_a, {size{1'b0}}};
    wire [2*size-1:0] partial_products[size-1:0];

    // Step 3: Generate partial products based on each bit of mul_b
    genvar i;
    generate
        for (i = 0; i < size; i = i + 1) begin : gen_partial_products
            // Step 3a: If mul_b[i] is 1, left shift a_ext by i positions
            // Step 3b: If mul_b[i] is 0, partial product is set to 0
            assign partial_products[i] = (mul_b[i] == 1'b1) ? (a_ext << i) : 'd0;
        end
    endgenerate

    // Step 4: Intermediate registers to store sum values
    reg [2*size-1:0] sum_reg1, sum_reg2, sum_reg3, sum_reg4; // Added sum_reg4 for additional stage

    // Step 4: Calculate intermediate sums on clock edge or reset
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Step 4a: Reset condition, set registers to 0
            sum_reg1 <= 'd0;
            sum_reg2 <= 'd0;
            sum_reg3 <= 'd0;
            sum_reg4 <= 'd0; // Ensure sum_reg4 is reset
        end else begin
            // Step 4b: Update registers with sum of partial products
            sum_reg1 <= partial_products[0] + partial_products[1];
            sum_reg2 <= partial_products[2] + partial_products[3];
            sum_reg3 <= sum_reg1 + sum_reg2; // Accumulate partial sums
            sum_reg4 <= sum_reg3; // Propagate to next stage
        end
    end

    // Step 5: Final product calculation on clock edge or reset
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Step 5a: Reset condition, set mul_out to 0
            mul_out <= 'd0;
        end else begin
            // Step 5b: Update mul_out with final sum from accumulated register
            mul_out <= sum_reg4; // Use final stage for output
        end
    end

endmodule
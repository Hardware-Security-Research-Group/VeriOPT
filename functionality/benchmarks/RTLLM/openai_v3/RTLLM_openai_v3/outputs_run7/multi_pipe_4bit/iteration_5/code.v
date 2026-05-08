`timescale 1ns/1ns

module multi_pipe_4bit #(parameter size = 4) (
    input clk,
    input rst_n,
    input [size-1:0] mul_a,
    input [size-1:0] mul_b,
    output reg [2*size-1:0] mul_out
);

    // Extend input signals by adding "size" number of zeros
    wire [2*size-1:0] a_ext = {mul_a, {size{1'b0}}};
    wire [2*size-1:0] partial_products[size-1:0];

    // Generate partial products based on each bit of mul_b
    genvar i;
    generate
        for (i = 0; i < size; i = i + 1) begin : gen_partial_products
            // Calculate partial products based on multiplier bits
            assign partial_products[i] = (mul_b[i] == 1'b1) ? (a_ext << i) : 'd0;
        end
    endgenerate

    // Intermediate registers to store sum values
    reg [2*size-1:0] sum_reg1, sum_reg2, sum_reg3, sum_reg4;

    // Calculate intermediate sums on clock edge or reset
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset all registers
            sum_reg1 <= 'd0;
            sum_reg2 <= 'd0;
            sum_reg3 <= 'd0;
            sum_reg4 <= 'd0;
        end else begin
            // Update registers with calculated sums
            sum_reg1 <= partial_products[0] + partial_products[1];
            sum_reg2 <= partial_products[2] + partial_products[3];
            sum_reg3 <= sum_reg1 + sum_reg2;
            sum_reg4 <= sum_reg3;
        end
    end

    // Final product calculation on clock edge or reset
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset final output
            mul_out <= 'd0;
        end else begin
            // Update final output with accumulated result
            mul_out <= sum_reg4;
        end
    end

endmodule
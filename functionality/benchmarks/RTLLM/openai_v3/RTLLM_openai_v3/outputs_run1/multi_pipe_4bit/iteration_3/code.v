`timescale 1ns/1ns

// Module for 4-bit unsigned number pipeline multiplier
module multi_pipe_4bit #(
    parameter size = 4 // Step 1: Define the size parameter for input width
) (
    input clk, // Clock signal
    input rst_n, // Active-low reset signal
    input [size-1:0] mul_a, // Multiplicand input
    input [size-1:0] mul_b, // Multiplier input
    output reg [2*size-1:0] mul_out // Product output
);

    // Step 2: Extend Input Signals
    // Extend inputs by adding 'size' zero bits at the MSB positions
    wire [2*size-1:0] extended_a = {{size{1'b0}}, mul_a};
    wire [2*size-1:0] extended_b = {{size{1'b0}}, mul_b};

    // Internal Registers
    reg [size-1:0] reg_a, reg_b; // Registers for storing inputs
    reg [2*size-1:0] partial_sum [0:size-1]; // Registers for storing partial products
    reg [2*size-1:0] mul_out_reg; // Register for storing final product

    // Step 3: Initialize Registers
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            reg_a <= 0;
            reg_b <= 0;
            mul_out_reg <= 0;
        end else begin
            reg_a <= mul_a;
            reg_b <= mul_b;
        end
    end

    // Step 4: Calculate Partial Products
    generate
        genvar i; // Declare 'i' as a 'genvar' for the generate loop (Fix for error)
        for (i = 0; i < size; i = i + 1) begin : multiply
            always @(posedge clk or negedge rst_n) begin
                if (!rst_n) begin
                    partial_sum[i] <= 0;
                end else if (reg_b[i]) begin
                    partial_sum[i] <= extended_a << i;
                end else begin
                    partial_sum[i] <= 0;
                end
            end
        end
    endgenerate

    // Step 5: Sum Partial Products
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_out_reg <= 0;
        end else begin
            // Sum the partial products for final output
            mul_out_reg <= partial_sum[0] + partial_sum[1] + partial_sum[2] + partial_sum[3];
        end
    end

    // Step 6: Assign the Output
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_out <= 0;
        end else begin
            // Assign the computed product to the output
            mul_out <= mul_out_reg;
        end
    end

endmodule
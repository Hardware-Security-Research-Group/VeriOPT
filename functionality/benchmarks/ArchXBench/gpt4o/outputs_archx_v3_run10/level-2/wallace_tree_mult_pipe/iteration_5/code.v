`timescale 1ns/1ns

// Full Adder Module
module full_adder (
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (cin & a);
endmodule

// Half Adder Module
module half_adder (
    input a,
    input b,
    output sum,
    output cout
);
    assign sum = a ^ b;
    assign cout = a & b;
endmodule

// Wallace Tree Multiplier Module
module wallace_tree_mult #(
    parameter WIDTH = 16,
    parameter PIPELINED = 1
) (
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input valid_in,
    output reg [2*WIDTH-1:0] product,
    output reg valid_out,
    output reg done
);

    // Declare partial products
    wire [WIDTH-1:0] partial_products [0:WIDTH-1];
    genvar i, j;

    // Step 1: Partial Product Generation
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin : partial_product_gen
            for (j = 0; j < WIDTH; j = j + 1) begin : partial_product_gen_inner
                assign partial_products[i][j] = a[i] & b[j];
            end
        end
    endgenerate

    // Step 2: Expanded CSA Tree
    // Fix: Complete the CSA tree to handle full reduction of partial products
    reg [2*WIDTH-1:0] sum_stage, carry_stage;
    wire [2*WIDTH:0] cpa_sum;
    wire [2*WIDTH:0] cpa_carry;

    // Example CSA logic (expand this logic to handle full-width)
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            // Reset sum and carry stages
            sum_stage <= 0;
            carry_stage <= 0;
        end else begin
            // Implement the CSA logic here
            // This is a placeholder example combining all partial products
            {carry_stage, sum_stage} = {partial_products[0], 1'b0} + {partial_products[1], 1'b0};
            // More stages should be added to fully reduce the partial products
        end
    end

    // Step 3: Final Carry-Propagate Adder
    assign {cpa_carry, cpa_sum} = sum_stage + carry_stage;

    // Step 4: Pipelining and Control Logic
    reg [2*WIDTH-1:0] pipeline_reg;
    reg valid_pipeline_reg;

    // Fix: Correct reset logic to use negedge for active-low reset
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            pipeline_reg <= 0;
            valid_pipeline_reg <= 0;
        end else begin
            pipeline_reg <= cpa_sum[2*WIDTH-1:0];
            valid_pipeline_reg <= valid_in;
        end
    end

    // Step 5: Output Handling
    // Fix: Correct reset logic to use negedge for active-low reset
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            product <= 0;
            valid_out <= 0;
            done <= 0;
        end else begin
            product <= pipeline_reg;
            valid_out <= valid_pipeline_reg;
            done <= valid_pipeline_reg;
        end
    end

endmodule
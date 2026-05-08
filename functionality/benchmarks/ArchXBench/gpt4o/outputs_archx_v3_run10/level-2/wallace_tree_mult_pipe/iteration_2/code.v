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
    // Fix: Expand CSA tree to handle full reduction of partial products
    reg [WIDTH:0] sum_stage1 [0:WIDTH-1], carry_stage1 [0:WIDTH-1];
    reg [WIDTH+1:0] sum_stage2 [0:WIDTH-1], carry_stage2 [0:WIDTH-1];
    reg [WIDTH+2:0] sum_stage3, carry_stage3;
    wire [WIDTH+3:0] final_sum, final_carry;
    
    // Initial CSA stage
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin : csa_stage1
            if (i < WIDTH-1) begin
                full_adder fa1 (
                    .a(partial_products[i][0]),
                    .b(partial_products[i+1][0]),
                    .cin(partial_products[i+2][0]),
                    .sum(sum_stage1[i][0]),
                    .cout(carry_stage1[i][0])
                );
            end
        end
    endgenerate

    // Second CSA stage
    generate
        for (i = 0; i < WIDTH/2; i = i + 1) begin : csa_stage2
            full_adder fa2 (
                .a(sum_stage1[2*i][0]),
                .b(carry_stage1[2*i][0]),
                .cin(sum_stage1[2*i+1][0]),
                .sum(sum_stage2[i][0]),
                .cout(carry_stage2[i][0])
            );
        end
    endgenerate

    // Third CSA stage
    always @(*) begin
        {carry_stage3, sum_stage3} = sum_stage2[0] + carry_stage2[0];
    end

    // Step 3: Final Carry-Propagate Adder
    assign {final_carry, final_sum} = sum_stage3 + carry_stage3;

    // Step 4: Pipelining and Control Logic
    reg [2*WIDTH-1:0] pipeline_reg;
    reg valid_pipeline_reg;

    // Fix: Correct reset logic to use negedge for active-low reset
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            pipeline_reg <= 0;
            valid_pipeline_reg <= 0;
        end else begin
            pipeline_reg <= {final_carry, final_sum};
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
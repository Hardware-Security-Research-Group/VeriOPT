`timescale 1ns/1ps

// Partial Product Generator Module
module partial_product_gen #(parameter WIDTH = 16) (
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    output reg [WIDTH-1:0][WIDTH-1:0] partial_products
);
    integer i;
    always @(*) begin
        // Step 1: Generate all partial products in parallel
        for (i = 0; i < WIDTH; i = i + 1) begin
            partial_products[i] = a & {WIDTH{b[i]}};
        end
    end
endmodule

// Carry-Save Adder Module
module carry_save_adder (
    input a, b, cin,
    output sum, cout
);
    // Full Adder Logic for CSA
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (cin & a);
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

    // Internal signals
    reg [WIDTH-1:0][WIDTH-1:0] partial_products;
    reg [2*WIDTH-1:0] sum, carry;
    reg [2*WIDTH-1:0] pipeline_reg [0:WIDTH-1]; // Pipeline registers for CSA
    integer i, j, stage;

    // Step 1: Partial Product Generation
    partial_product_gen #(.WIDTH(WIDTH)) pp_gen (
        .a(a),
        .b(b),
        .partial_products(partial_products)
    );

    // Step 2: CSA Tree Construction with Pipelining
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum <= 0;
            carry <= 0;
            valid_out <= 0;
            done <= 0;
            for (stage = 0; stage < WIDTH; stage = stage + 1) begin
                pipeline_reg[stage] <= 0;
            end
        end else if (valid_in) begin
            // Reset sum and carry for new computation
            sum <= 0;
            carry <= 0;

            // CSA Tree Logic
            for (i = 0; i < WIDTH; i = i + 1) begin
                for (j = 0; j < WIDTH; j = j + 1) begin
                    // Sub-step 2a: Full adders for each partial product bit
                    {carry[i+1], sum[i]} = {carry[i+1], sum[i]} + 
                                            (partial_products[i][j] << j);
                end

                if (PIPELINED) begin
                    // Sub-step 2b: Pipeline registers between CSA stages
                    if (i < WIDTH-1) begin
                        pipeline_reg[i+1] <= {carry, sum};
                    end
                end
            end

            // Step 3: Final Carry-Propagate Adder (CPA)
            // Sub-step 3a: Ripple-carry adder for demonstration
            product <= sum + carry;
            valid_out <= 1;
            done <= 1;
        end
    end

endmodule
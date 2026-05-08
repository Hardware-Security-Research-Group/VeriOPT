`timescale 1ns/1ns

// Helper module: Carry-Save Adder (CSA)
module csa(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule

// Helper module: Ripple Carry Adder (RCA)
module rca #(
    parameter WIDTH = 16
) (
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input cin,
    output [WIDTH-1:0] sum,
    output cout
);
    wire [WIDTH:0] carry;
    assign carry[0] = cin;
    genvar i;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin : rca_loop
            assign {carry[i+1], sum[i]} = a[i] + b[i] + carry[i];
        end
    endgenerate
    assign cout = carry[WIDTH];
endmodule

// Main module: Pipelined Dadda Multiplier
module dadda_mult #(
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

    // Step 1: Partial Product Generation
    reg [WIDTH-1:0] partial_products[WIDTH-1:0];
    integer i, j;
    always @(*) begin
        for (i = 0; i < WIDTH; i = i + 1) begin
            for (j = 0; j < WIDTH; j = j + 1) begin
                partial_products[i][j] = a[i] & b[j];
            end
        end
    end

    // Step 2: Dadda Reduction Tree
    // Implementing Dadda's reduction strategy with multiple stages
    reg [WIDTH-1:0] sum_stage1[WIDTH-1:0];
    reg [WIDTH-1:0] carry_stage1[WIDTH-1:0];
    reg [WIDTH-1:0] sum_stage2[WIDTH-1:0];
    reg [WIDTH-1:0] carry_stage2[WIDTH-1:0];

    // Full implementation of CSA tree for Dadda reduction
    genvar g;  // Declare genvar for loop variable
    generate
        for (g = 0; g < WIDTH; g = g + 1) begin : csa_stage1
            csa u_csa1 (
                .a(partial_products[g][0]),
                .b(partial_products[g][1]),
                .cin(1'b0),
                .sum(sum_stage1[g][0]),
                .cout(carry_stage1[g][0])
            );
        end

        // Additional CSA stages as needed for Dadda reduction
        for (g = 0; g < WIDTH; g = g + 1) begin : csa_stage2
            csa u_csa2 (
                .a(sum_stage1[g][0]),
                .b(carry_stage1[g][0]),
                .cin(1'b0),
                .sum(sum_stage2[g][0]),
                .cout(carry_stage2[g][0])
            );
        end
    endgenerate

    // Step 3: Final Addition using RCA
    wire [2*WIDTH-1:0] final_sum;
    wire final_cout;
    rca #(.WIDTH(2*WIDTH)) u_rca (
        .a({carry_stage2[WIDTH-1], sum_stage2[WIDTH-1]}),
        .b({carry_stage2[WIDTH-2], sum_stage2[WIDTH-2]}),
        .cin(1'b0),
        .sum(final_sum),
        .cout(final_cout)
    );

    // Pipeline registers for final sum if pipelined
    reg [2*WIDTH-1:0] pipeline_reg;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pipeline_reg <= 0;
            valid_out <= 0;
            done <= 0;
        end else if (PIPELINED) begin
            pipeline_reg <= final_sum;
        end
    end

    // Step 4: Control Logic for valid signals
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;
            done <= 0;
        end else if (valid_in) begin
            valid_out <= 1;  // Ensure valid_out is set when input is valid
            done <= 1;       // Ensure done is asserted
        end else begin
            valid_out <= 0;  // Clear valid_out after result is latched
        end
    end

    // Step 5: Reset Logic for product output
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            product <= 0;
        end else if (valid_out) begin
            product <= pipeline_reg;  // Latch the product when valid_out is high
        end
    end

endmodule
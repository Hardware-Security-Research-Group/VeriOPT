`timescale 1ns/1ps

// Helper module for Carry-Save Adder (CSA)
module CSA (
    input [1:0] in_a,
    input [1:0] in_b,
    input [1:0] in_c,
    output reg sum,
    output reg carry
);
    always @(*) begin
        {carry, sum} = in_a + in_b + in_c;
    end
endmodule

// Helper module for Carry-Propagate Adder (CPA)
module CPA #(parameter WIDTH = 16) (
    input [WIDTH-1:0] sum_in,
    input [WIDTH-1:0] carry_in,
    output [WIDTH:0] sum_out
);
    assign sum_out = sum_in + carry_in;
endmodule

// Main Dadda Multiplier Module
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

    // Declarations
    reg [WIDTH-1:0] partial_products [0:WIDTH-1];
    reg [WIDTH-1:0] intermediate_results [0:WIDTH-1][0:WIDTH-1];
    reg [WIDTH-1:0] pipeline_regs [0:WIDTH-1][0:WIDTH-1];
    reg [WIDTH-1:0] final_sum;
    reg [WIDTH-1:0] final_carry;

    integer i, j, k;

    // Step 1: Partial Product Generation
    always @(*) begin
        for (i = 0; i < WIDTH; i = i + 1) begin
            for (j = 0; j < WIDTH; j = j + 1) begin
                partial_products[i][j] = a[i] & b[j];
            end
        end
    end

    // Step 2: Dadda Reduction Stages using CSA
    // Implementing a more detailed Dadda reduction pattern
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < WIDTH; i = i + 1) begin
                for (j = 0; j < WIDTH; j = j + 1) begin
                    intermediate_results[i][j] <= 0;
                end
            end
        end else begin
            // Example of multiple reduction stages
            // This example assumes WIDTH is 4 for simplicity, adjust for actual WIDTH
            for (i = 0; i < WIDTH - 1; i = i + 1) begin
                for (j = 0; j < WIDTH - 1; j = j + 1) begin
                    // Fix: Correct instantiation and input size for CSA
                    CSA csa_inst1 (
                        .in_a(partial_products[i][j +: 2]),  // Fix: Use part-select to ensure correct input size
                        .in_b(partial_products[i+1][j +: 2]),
                        .in_c(partial_products[i+2][j +: 2]),
                        .sum(intermediate_results[i][j]),
                        .carry(intermediate_results[i+1][j])
                    );
                    // Fix: Ensure multiple stages are correctly defined
                    if (i < WIDTH - 2) begin
                        CSA csa_inst2 (
                            .in_a(intermediate_results[i][j +: 2]),
                            .in_b(intermediate_results[i+1][j +: 2]),
                            .in_c(intermediate_results[i+2][j +: 2]),
                            .sum(intermediate_results[i][j]),
                            .carry(intermediate_results[i+1][j])
                        );
                    end
                end
            end
        end
    end

    // Step 3: Pipeline Registers between CSA stages
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < WIDTH; i = i + 1) begin
                for (j = 0; j < WIDTH; j = j + 1) begin
                    pipeline_regs[i][j] <= 0;
                end
            end
        end else if (PIPELINED) begin
            for (i = 0; i < WIDTH; i = i + 1) begin
                for (j = 0; j < WIDTH; j = j + 1) begin
                    pipeline_regs[i][j] <= intermediate_results[i][j];
                end
            end
        end
    end

    // Step 4: Final Carry-Propagate Adder (CPA)
    // Assuming final CPA takes last stage of pipeline_regs
    CPA #(WIDTH) cpa_inst (
        .sum_in(pipeline_regs[WIDTH-1][WIDTH-1]),
        .carry_in(0),  // Assume carry-in is zero for simplicity
        .sum_out({final_carry, final_sum})
    );

    // Step 5: Output Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            product <= 0;
            valid_out <= 0;
            done <= 0;
        end else if (valid_in) begin
            product <= {final_carry, final_sum};
            valid_out <= 1;
            done <= 1;
        end else begin
            valid_out <= 0;
            done <= 0;
        end
    end

endmodule
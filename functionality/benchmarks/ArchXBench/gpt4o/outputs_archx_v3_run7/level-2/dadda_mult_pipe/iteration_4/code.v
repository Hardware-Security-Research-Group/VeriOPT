`timescale 1ns/1ps

// Helper Module: Carry Save Adder
module csa #(
    parameter WIDTH = 16
)(
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [WIDTH-1:0] cin,
    output [WIDTH-1:0] sum,
    output [WIDTH-1:0] cout
);
    // Fix: Ensure correct bit-width handling and sum/carry calculation
    assign {cout, sum} = a + b + cin;
endmodule

// Helper Module: Ripple-Carry Adder
module rca #(
    parameter WIDTH = 16
)(
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    output [WIDTH-1:0] sum,
    output cout
);
    // Fix: Ensure correct bit-width handling and sum/carry calculation
    assign {cout, sum} = a + b;
endmodule

// Main Module: Pipelined Dadda Multiplier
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

    // Internal registers and wires
    reg [WIDTH-1:0] partial_products [0:WIDTH-1][0:WIDTH-1];
    reg [WIDTH-1:0] row_reduction [0:WIDTH-1][2:0]; // Intermediate sums and carries
    reg [WIDTH-1:0] pipeline_regs [0:WIDTH-1];
    reg [WIDTH-1:0] final_sum, final_carry;
    reg valid_pipeline [0:WIDTH-1];

    integer i, j;

    // Step 1: Partial Product Generation
    always @(*) begin
        for (i = 0; i < WIDTH; i = i + 1) begin
            for (j = 0; j < WIDTH; j = j + 1) begin
                partial_products[i][j] = a[i] & b[j];
            end
        end
    end

    // Step 2: Dadda Reduction Stages
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix: Proper initialization of all registers on reset
            for (i = 0; i < WIDTH; i = i + 1) begin
                pipeline_regs[i] <= 0;
                valid_pipeline[i] <= 0;
                row_reduction[i][0] <= 0;
                row_reduction[i][1] <= 0;
                row_reduction[i][2] <= 0;
            end
        end else begin
            // Fix: Implement Dadda reduction with pipelining
            for (i = 0; i < WIDTH-1; i = i + 1) begin
                // Use Carry Save Adders (CSAs) for reduction
                csa #(.WIDTH(WIDTH)) csa_instance(
                    .a(row_reduction[i][0]),
                    .b(row_reduction[i][1]),
                    .cin(row_reduction[i][2]),
                    .sum(row_reduction[i+1][0]),
                    .cout(row_reduction[i+1][1])
                );

                if (PIPELINED) begin
                    pipeline_regs[i] <= row_reduction[i+1][0];
                    valid_pipeline[i] <= valid_in;
                end
            end
        end
    end

    // Step 3: Final Carry-Propagate Adder (CPA)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            final_sum <= 0;
            final_carry <= 0;
        end else if (PIPELINED) begin
            // Fix: Correct connection to RCA and ensure proper initialization
            rca #(.WIDTH(WIDTH)) rca_instance(
                .a(row_reduction[WIDTH-1][0]),
                .b(row_reduction[WIDTH-1][1]),
                .sum(final_sum),
                .cout(final_carry)
            );
        end
    end

    // Step 4: Valid Signal Propagation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;
        end else begin
            valid_out <= valid_pipeline[WIDTH-1];
        end
    end

    // Step 5: Output Assignment
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            product <= 0;
            done <= 0;
        end else begin
            // Fix: Ensure correct assignment of the final product
            product <= {final_carry, final_sum};
            done <= valid_out;
        end
    end

endmodule
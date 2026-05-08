`timescale 1ns/1ns

// Helper module: Carry-Save Adder (CSA)
module csa #(parameter WIDTH = 16) (
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [WIDTH-1:0] cin,
    output [WIDTH-1:0] sum,
    output [WIDTH-1:0] cout
);
    assign {cout, sum} = a + b + cin;
endmodule

// Helper module: Carry-Propagate Adder (CPA)
module cpa #(parameter WIDTH = 16) (
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    output [WIDTH-1:0] sum
);
    assign sum = a + b;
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

    // Step 1: Parameter and Signal Declarations
    // Fix: Extend array size to accommodate all stages, including the final stage
    reg [WIDTH-1:0] partial_products[0:WIDTH-1];
    reg [WIDTH-1:0] sum[0:WIDTH];    // Fixed size: 0 to WIDTH inclusive
    reg [WIDTH-1:0] carry[0:WIDTH];  // Fixed size: 0 to WIDTH inclusive
    reg [WIDTH-1:0] pipeline_reg[0:WIDTH-1][1:0]; // Pipeline registers for stages
    reg pipeline_valid[0:WIDTH-1]; // Valid signal for pipeline stages

    integer i, j;

    // Step 2: Partial Product Generation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < WIDTH; i = i + 1) begin
                partial_products[i] <= 0;
            end
        end else begin
            for (i = 0; i < WIDTH; i = i + 1) begin
                partial_products[i] <= a & {WIDTH{b[i]}};
            end
        end
    end

    // Step 3: Dadda Reduction Stages
    generate
        genvar k;
        for (k = 0; k < WIDTH-1; k = k + 1) begin : reduction_stages
            csa #(WIDTH) csa_inst (
                .a(partial_products[k]),
                .b(sum[k]),
                .cin(carry[k]),
                .sum(sum[k+1]),    // Fixed: Access within bounds
                .cout(carry[k+1])  // Fixed: Access within bounds
            );

            // Step 4: Insert pipeline registers if pipelined
            // Fix: Ensure valid indexing within bounds
            if (PIPELINED) begin
                always @(posedge clk or posedge rst) begin
                    if (rst) begin
                        pipeline_reg[k][0] <= 0;
                        pipeline_reg[k][1] <= 0;
                        pipeline_valid[k] <= 0;
                    end else begin
                        pipeline_reg[k][0] <= sum[k];
                        pipeline_reg[k][1] <= carry[k];
                        pipeline_valid[k] <= valid_in;
                    end
                end
            end
        end
    endgenerate

    // Step 5: Final Carry-Propagate Adder (CPA)
    wire [WIDTH-1:0] final_sum;
    cpa #(WIDTH) cpa_inst (
        .a(sum[WIDTH-1]),    // Fixed: Corrected to access within bounds
        .b(carry[WIDTH-1]),  // Fixed: Corrected to access within bounds
        .sum(final_sum)
    );

    // Step 6: Valid Signal Propagation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;
        end else begin
            valid_out <= pipeline_valid[WIDTH-2];
        end
    end

    // Step 7: Output Assignment
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            product <= 0;
            done <= 0;
        end else begin
            product <= final_sum;
            done <= pipeline_valid[WIDTH-2];
        end
    end

endmodule
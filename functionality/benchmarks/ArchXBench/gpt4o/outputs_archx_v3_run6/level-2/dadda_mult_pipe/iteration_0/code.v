`timescale 1ns/1ps

// Helper Module: Carry-Save Adder (CSA)
module carry_save_adder(
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [WIDTH-1:0] cin,
    output [WIDTH-1:0] sum,
    output [WIDTH-1:0] carry
);
    assign sum = a ^ b ^ cin; // Sum output of CSA
    assign carry = (a & b) | (b & cin) | (cin & a); // Carry output of CSA
endmodule

// Helper Module: Ripple Carry Adder (RCA)
module ripple_carry_adder(
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    output [WIDTH-1:0] sum,
    output carry_out
);
    assign {carry_out, sum} = a + b; // Simple ripple carry adder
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

    // Step 1: Partial Product Generation
    reg [WIDTH-1:0] partial_products[WIDTH-1:0];
    integer i, j;
    always @* begin
        for (i = 0; i < WIDTH; i = i + 1) begin
            for (j = 0; j < WIDTH; j = j + 1) begin
                partial_products[i][j] = a[i] & b[j]; // Generate partial products
            end
        end
    end

    // Step 2: Dadda Reduction Stages
    // Implement Dadda's column height strategy
    reg [WIDTH-1:0] stage_results[0:WIDTH-1];
    reg [WIDTH-1:0] carry_results[0:WIDTH-1];
    wire [WIDTH-1:0] sum_wire[0:WIDTH-1];
    wire [WIDTH-1:0] carry_wire[0:WIDTH-1];
    
    // CSA instances for Dadda reduction stages
    generate
        genvar k;
        for (k = 0; k < WIDTH; k = k + 1) begin : csa_stages
            carry_save_adder #(WIDTH) csa (
                .a(partial_products[k]),
                .b(stage_results[k]),
                .cin(carry_results[k]),
                .sum(sum_wire[k]),
                .carry(carry_wire[k])
            );
        end
    endgenerate

    // Step 3: Final Summation using Ripple Carry Adder
    reg [2*WIDTH-1:0] final_sum;
    wire [WIDTH-1:0] rca_sum;
    wire rca_carry_out;

    ripple_carry_adder #(WIDTH) rca (
        .a(sum_wire[WIDTH-1]),
        .b({carry_wire[WIDTH-1], 1'b0}), // Align carry for addition
        .sum(rca_sum),
        .carry_out(rca_carry_out)
    );

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            final_sum <= 0;
        end else begin
            final_sum <= {rca_carry_out, rca_sum} + final_sum;
        end
    end

    // Step 4: Output Valid Signal
    reg [PIPELINED-1:0] valid_pipeline;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_pipeline <= 0;
        end else begin
            valid_pipeline <= {valid_pipeline[PIPELINED-2:0], valid_in};
        end
    end

    // Step 5: Reset and Clocking
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            product <= 0;
            valid_out <= 0;
            done <= 0;
        end else begin
            product <= final_sum;
            valid_out <= valid_pipeline[PIPELINED-1];
            done <= valid_pipeline[PIPELINED-1];
        end
    end

endmodule
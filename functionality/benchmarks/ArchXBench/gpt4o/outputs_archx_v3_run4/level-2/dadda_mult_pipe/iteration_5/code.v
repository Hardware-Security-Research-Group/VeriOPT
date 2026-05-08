`timescale 1ns/1ns

// Helper module: Carry-Save Adder (CSA)
module csa #(parameter WIDTH = 16) (
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [WIDTH-1:0] cin,
    output [WIDTH-1:0] sum,
    output [WIDTH-1:0] cout
);
    // Properly assign the outputs of the CSA
    assign {cout, sum} = a + b + cin;
endmodule

// Helper module: Carry-Propagate Adder (CPA)
module cpa #(parameter WIDTH = 16) (
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    output [WIDTH-1:0] sum
);
    // Properly assign the sum output for CPA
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
    reg [WIDTH-1:0] partial_products[0:WIDTH-1];
    reg [WIDTH-1:0] sum[0:WIDTH];    // Fixed size: 0 to WIDTH inclusive
    reg [WIDTH-1:0] carry[0:WIDTH];  // Fixed size: 0 to WIDTH inclusive
    reg pipeline_valid[0:WIDTH];     // Valid signal for pipeline stages

    integer i;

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
            wire [WIDTH-1:0] sum_wire, carry_wire;  // Wires for intermediate connections
            csa #(WIDTH) csa_inst (
                .a(partial_products[k]),
                .b(sum[k]),
                .cin(carry[k]),
                .sum(sum_wire),    // Use wires for CSA outputs
                .cout(carry_wire)  // Use wires for CSA outputs
            );

            // Step 4: Insert pipeline registers if pipelined
            if (PIPELINED) begin
                always @(posedge clk or posedge rst) begin
                    if (rst) begin
                        sum[k+1] <= 0;
                        carry[k+1] <= 0;
                        pipeline_valid[k] <= 0;
                    end else begin
                        sum[k+1] <= sum_wire;  // Store CSA outputs in registers
                        carry[k+1] <= carry_wire;  // Store CSA outputs in registers
                        pipeline_valid[k] <= valid_in && (k == 0 ? valid_in : pipeline_valid[k-1]);  // Ensure valid propagation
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

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            product <= 0;
            valid_out <= 0;
            done <= 0;
        end else begin
            product <= {carry[WIDTH-1], final_sum};  // Fix: Correct product assignment
            valid_out <= pipeline_valid[WIDTH-1];  // Fix: Ensure valid signal timing
            done <= pipeline_valid[WIDTH-1];       // Fix: Ensure done signal timing
        end
    end

endmodule
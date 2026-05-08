`timescale 1ns/1ns

// Helper module for a single 1-bit full adder
module full_adder (
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    assign {cout, sum} = a + b + cin;
endmodule

// Main module for 64-bit ripple carry adder with pipelining
module adder_pipe_64bit (
    input clk,
    input rst_n,
    input i_en,
    input [63:0] adda,
    input [63:0] addb,
    output reg [64:0] result,
    output reg o_en
);

    // Parameters
    parameter WIDTH = 64;
    parameter PIPELINE_STAGES = 4; // Example number of pipeline stages

    // Registers for pipelining
    reg [WIDTH-1:0] reg_a [0:PIPELINE_STAGES-1];
    reg [WIDTH-1:0] reg_b [0:PIPELINE_STAGES-1];
    reg [WIDTH:0] pipeline_sums [0:PIPELINE_STAGES-1];
    reg [PIPELINE_STAGES-1:0] enable_pipeline;

    // Step 2: Register Input Operands
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset all pipeline registers
            integer i;
            for (i = 0; i < PIPELINE_STAGES; i = i + 1) begin
                reg_a[i] <= 0;
                reg_b[i] <= 0;
                pipeline_sums[i] <= 0;
                enable_pipeline[i] <= 0;
            end
            o_en <= 0;
        end else begin
            // Shift the pipeline registers on each clock cycle
            if (i_en) begin
                reg_a[0] <= adda;
                reg_b[0] <= addb;
                enable_pipeline[0] <= 1;
            end
            integer j;
            for (j = 1; j < PIPELINE_STAGES; j = j + 1) begin
                reg_a[j] <= reg_a[j-1];
                reg_b[j] <= reg_b[j-1];
                pipeline_sums[j] <= pipeline_sums[j-1];
                enable_pipeline[j] <= enable_pipeline[j-1];
            end
            o_en <= enable_pipeline[PIPELINE_STAGES-1];
        end
    end

    // Step 3 & 4: Perform Addition in Pipeline Stages
    always @* begin
        integer k;
        wire [WIDTH:0] carry;
        assign carry[0] = 0; // Initial carry is zero
        for (k = 0; k < WIDTH; k = k + 1) begin : adder_loop
            // Correct syntax and ensure proper instantiation
            full_adder fa (
                .a(reg_a[PIPELINE_STAGES-1][k]),
                .b(reg_b[PIPELINE_STAGES-1][k]),
                .cin(carry[k]),
                .sum(pipeline_sums[PIPELINE_STAGES-1][k]),
                .cout(carry[k+1])
            );
        end
        // Ensure the final carry is correctly assigned to the most significant bit
        pipeline_sums[PIPELINE_STAGES-1][WIDTH] = carry[WIDTH];
    end

    // Step 6: Final Sum Calculation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            result <= 0;
        end else if (o_en) begin
            result <= pipeline_sums[PIPELINE_STAGES-1];
        end
    end

endmodule
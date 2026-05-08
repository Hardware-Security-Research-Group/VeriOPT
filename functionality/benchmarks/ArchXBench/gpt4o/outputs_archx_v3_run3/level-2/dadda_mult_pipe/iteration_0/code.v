`timescale 1ns/1ns

// Helper module for Carry-Save Adder (CSA)
module csa (
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    assign sum = a ^ b ^ cin; // Sum calculation
    assign cout = (a & b) | (b & cin) | (a & cin); // Carry-out calculation
endmodule

// Dadda Multiplier with Pipelined Stages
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
    // 1.1 Use nested loops to generate partial products for each bit pair from `a` and `b`.
    reg [WIDTH-1:0] partial_products [0:WIDTH-1];
    genvar i, j;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin : row
            for (j = 0; j < WIDTH; j = j + 1) begin : col
                assign partial_products[i][j] = a[i] & b[j];
            end
        end
    endgenerate

    // Step 2: Dadda Tree Reduction
    // 2.1 Determine the number of stages required based on the operand width and Dadda's reduction strategy.
    // 2.2 For each stage, use carry-save adders to reduce the number of rows of bits.
    reg [2*WIDTH-1:0] stages [0:WIDTH-1];
    reg [2*WIDTH-1:0] sum [0:WIDTH-1];
    reg [2*WIDTH-1:0] carry [0:WIDTH-1];
    reg [2*WIDTH-1:0] pipeline_regs [0:WIDTH-1];

    // Number of reduction stages determined by Dadda's strategy
    integer num_stages = $clog2(WIDTH); // Simplified for illustration purposes

    // Use CSAs for reduction
    generate
        for (i = 0; i < num_stages; i = i + 1) begin : stage
            for (j = 0; j < WIDTH; j = j + 1) begin : reduce
                // Use CSAs to reduce the number of rows
                csa csa_inst (
                    .a(partial_products[j][i]),
                    .b(partial_products[j][i+1]),
                    .cin(partial_products[j][i+2]),
                    .sum(sum[j][i]),
                    .cout(carry[j][i])
                );
            end

            // Step 2.3 If `PIPELINED` is enabled, introduce pipeline registers between stages
            if (PIPELINED) begin
                always @(posedge clk or posedge rst) begin
                    if (rst) begin
                        pipeline_regs[j] <= 0;
                    end else begin
                        pipeline_regs[j] <= sum[j] + carry[j];
                    end
                end
            end
        end
    endgenerate

    // Step 3: Final Carry-Propagate Adder (CPA)
    reg [2*WIDTH-1:0] final_sum, final_carry;
    always @(*) begin
        // Use a simple ripple carry adder for final sum (for illustration)
        {final_carry, final_sum} = sum[num_stages-1] + carry[num_stages-1];
    end

    // Step 4: Pipelining Control
    reg valid_pipeline [0:WIDTH-1];
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;
            done <= 0;
            valid_pipeline[0] <= 0;
        end else begin
            // 4.2 Use `valid_pipeline[]` to propagate the `valid_in` signal through the pipeline stages
            valid_pipeline[0] <= valid_in;
            for (i = 1; i < WIDTH; i = i + 1) begin
                valid_pipeline[i] <= valid_pipeline[i-1];
            end
            // 4.3 Set the `valid_out` signal based on the last stage of the pipeline
            valid_out <= valid_pipeline[WIDTH-1];
            // 4.4 Update `done` to indicate when the pipeline has completed processing an input
            done <= valid_pipeline[WIDTH-1];
        end
    end

    // Step 5: Output Logic
    // 5.1 Assign the final computed product to the `product` output
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            product <= 0;
        end else if (valid_pipeline[WIDTH-1]) begin
            product <= final_sum + final_carry; // Final product assignment
        end
    end

endmodule
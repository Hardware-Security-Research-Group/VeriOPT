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

    // Define num_stages as a local parameter with a constant value
    localparam integer num_stages = 3; // Example fixed value for simplification

    // Step 1: Partial Product Generation
    reg [WIDTH-1:0] partial_products [0:WIDTH-1];
    genvar pp_i, pp_j;
    generate
        for (pp_i = 0; pp_i < WIDTH; pp_i = pp_i + 1) begin : row
            for (pp_j = 0; pp_j < WIDTH; pp_j = pp_j + 1) begin : col
                assign partial_products[pp_i][pp_j] = a[pp_i] & b[pp_j];
            end
        end
    endgenerate

    // Step 2: Dadda Tree Reduction
    reg [2*WIDTH-1:0] stages [0:WIDTH-1];
    reg [2*WIDTH-1:0] sum [0:WIDTH-1];
    reg [2*WIDTH-1:0] carry [0:WIDTH-1];
    reg [2*WIDTH-1:0] pipeline_regs [0:WIDTH-1];

    // Use CSAs for reduction
    genvar stage_i, stage_j;
    generate
        for (stage_i = 0; stage_i < num_stages; stage_i = stage_i + 1) begin : stage
            for (stage_j = 0; stage_j < WIDTH; stage_j = stage_j + 1) begin : reduce
                csa csa_inst (
                    .a(partial_products[stage_j][stage_i]),
                    .b(partial_products[stage_j][stage_i+1]),
                    .cin(partial_products[stage_j][stage_i+2]),
                    .sum(sum[stage_j][stage_i]),
                    .cout(carry[stage_j][stage_i])
                );
            end
        end
    endgenerate

    // Step 2.3: If `PIPELINED` is enabled, introduce pipeline registers between stages
    always @(posedge clk or posedge rst) begin
        integer temp_stage_j; // Temporary variable for indexing
        if (rst) begin
            // Initialize all pipeline registers
            for (temp_stage_j = 0; temp_stage_j < WIDTH; temp_stage_j = temp_stage_j + 1) begin
                pipeline_regs[temp_stage_j] <= 0;
            end
            valid_pipeline <= {WIDTH{1'b0}}; // Reset valid pipeline
        end else begin
            // Correct pipeline propagation logic
            for (temp_stage_j = 0; temp_stage_j < WIDTH; temp_stage_j = temp_stage_j + 1) begin
                if (PIPELINED) begin
                    pipeline_regs[temp_stage_j] <= sum[temp_stage_j] + carry[temp_stage_j];
                end
            end
            valid_pipeline <= {valid_pipeline[WIDTH-2:0], valid_in}; // Propagate valid signal
        end
    end

    // Step 3: Final Carry-Propagate Adder (CPA)
    reg [2*WIDTH-1:0] final_sum, final_carry;
    always @(*) begin
        // Final CPA to sum last two rows
        {final_carry, final_sum} = {pipeline_regs[num_stages-1], 1'b0} + {carry[num_stages-1], 1'b0};
    end

    // Step 4: Pipelining Control
    reg valid_pipeline [0:WIDTH-1];
    integer vp_i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;
            done <= 0;
            valid_pipeline[0] <= 0;
        end else begin
            valid_pipeline[0] <= valid_in;
            for (vp_i = 1; vp_i < WIDTH; vp_i = vp_i + 1) begin
                valid_pipeline[vp_i] <= valid_pipeline[vp_i-1];
            end
            valid_out <= valid_pipeline[WIDTH-1];
            done <= valid_pipeline[WIDTH-1];
        end
    end

    // Step 5: Output Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            product <= 0;
        end else if (valid_pipeline[WIDTH-1]) begin
            product <= final_sum + final_carry;
        end
    end

endmodule
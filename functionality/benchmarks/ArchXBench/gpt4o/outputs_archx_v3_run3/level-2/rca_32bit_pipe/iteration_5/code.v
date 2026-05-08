`timescale 1ns/1ps

// Main module: Pipelined 32-bit Ripple Carry Adder
module pipelined_rca_32bit(
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input cin,
    output reg [31:0] sum,
    output reg cout
);

    // Parameters for pipeline stages
    localparam STAGES = 4;
    localparam BITS_PER_STAGE = 8;

    // Declare pipeline registers
    reg [BITS_PER_STAGE-1:0] pipeline_reg_A [0:STAGES-1];
    reg [BITS_PER_STAGE-1:0] pipeline_reg_B [0:STAGES-1];
    reg [BITS_PER_STAGE-1:0] pipeline_reg_sum [0:STAGES-1];
    reg [STAGES:0] carry; // Carry between stages, extra bit for final carry out

    // Input pipeline register logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize pipeline registers and carry on reset
            carry[0] <= 0;
            pipeline_reg_A[0] <= 0;
            pipeline_reg_B[0] <= 0;
        end else begin
            // Assign initial segments of A and B to the first stage
            pipeline_reg_A[0] <= A[7:0];
            pipeline_reg_B[0] <= B[7:0];
            carry[0] <= cin;
        end
    end

    // Intermediate pipeline stage processing
    genvar stage;
    generate
        for (stage = 0; stage < STAGES; stage = stage + 1) begin : PIPELINE_STAGE
            wire [BITS_PER_STAGE-1:0] stage_sum;
            wire stage_cout;

            // Ripple carry adder logic for each stage
            assign {stage_cout, stage_sum} = pipeline_reg_A[stage] + pipeline_reg_B[stage] + carry[stage];

            always @(posedge clk or posedge rst) begin
                if (rst) begin
                    // Clear intermediate sums and carries on reset
                    pipeline_reg_sum[stage] <= 0;
                    carry[stage+1] <= 0;
                end else begin
                    // Update sums and carry outputs
                    pipeline_reg_sum[stage] <= stage_sum;
                    carry[stage+1] <= stage_cout;
                end
            end

            // Pass intermediate registers to the next stage
            if (stage < STAGES-1) begin
                always @(posedge clk or posedge rst) begin
                    if (rst) begin
                        // Initialize next stage registers on reset
                        pipeline_reg_A[stage+1] <= 0;
                        pipeline_reg_B[stage+1] <= 0;
                    end else begin
                        // Pass current stage values to the next stage
                        pipeline_reg_A[stage+1] <= A[(stage+1)*BITS_PER_STAGE +: BITS_PER_STAGE];
                        pipeline_reg_B[stage+1] <= B[(stage+1)*BITS_PER_STAGE +: BITS_PER_STAGE];
                    end
                end
            end
        end
    endgenerate

    // Output logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Clear outputs on reset
            sum <= 0;
            cout <= 0;
        end else begin
            // Combine pipeline sums for final output
            sum <= {pipeline_reg_sum[3], pipeline_reg_sum[2], pipeline_reg_sum[1], pipeline_reg_sum[0]};
            cout <= carry[STAGES];
        end
    end

endmodule
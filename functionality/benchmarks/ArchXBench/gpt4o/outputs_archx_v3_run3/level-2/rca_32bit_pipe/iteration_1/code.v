`timescale 1ns/1ps

// Helper module: 8-bit Ripple Carry Adder
module ripple_carry_adder_8bit(
    input [7:0] A,
    input [7:0] B,
    input cin,
    output [7:0] sum,
    output cout
);
    // Internal carry signals
    wire [7:0] carry;

    // Full adders for each bit position
    assign {carry[0], sum[0]} = A[0] + B[0] + cin;
    assign {carry[1], sum[1]} = A[1] + B[1] + carry[0];
    assign {carry[2], sum[2]} = A[2] + B[2] + carry[1];
    assign {carry[3], sum[3]} = A[3] + B[3] + carry[2];
    assign {carry[4], sum[4]} = A[4] + B[4] + carry[3];
    assign {carry[5], sum[5]} = A[5] + B[5] + carry[4];
    assign {carry[6], sum[6]} = A[6] + B[6] + carry[5];
    assign {cout, sum[7]} = A[7] + B[7] + carry[6];
endmodule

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

    // Step 2: Declare pipeline registers
    reg [31:0] pipeline_reg_A [0:STAGES-1];
    reg [31:0] pipeline_reg_B [0:STAGES-1];
    reg [31:0] pipeline_reg_sum [0:STAGES-1];
    reg [4:0] carry; // Carry between stages, extra bit for final carry out

    // Step 3: Input pipeline register logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize pipeline registers and carry on reset
            pipeline_reg_A[0] <= 0;
            pipeline_reg_B[0] <= 0;
            carry[0] <= 0;
        end else begin
            pipeline_reg_A[0] <= A;
            pipeline_reg_B[0] <= B;
            carry[0] <= cin;
        end
    end

    // Step 4: Intermediate pipeline stage processing
    genvar stage;
    generate
        for (stage = 0; stage < STAGES; stage = stage + 1) begin : PIPELINE_STAGE
            reg [BITS_PER_STAGE-1:0] stage_sum;
            reg stage_cout;

            ripple_carry_adder_8bit adder (
                .A(pipeline_reg_A[stage][BITS_PER_STAGE*stage +: BITS_PER_STAGE]),
                .B(pipeline_reg_B[stage][BITS_PER_STAGE*stage +: BITS_PER_STAGE]),
                .cin(carry[stage]),
                .sum(stage_sum),
                .cout(stage_cout)
            );

            always @(posedge clk or posedge rst) begin
                if (rst) begin
                    // Clear intermediate sums and carries on reset
                    pipeline_reg_sum[stage][BITS_PER_STAGE*stage +: BITS_PER_STAGE] <= 0;
                    carry[stage+1] <= 0;
                end else begin
                    // Update sums and carry outputs
                    pipeline_reg_sum[stage][BITS_PER_STAGE*stage +: BITS_PER_STAGE] <= stage_sum;
                    carry[stage+1] <= stage_cout;
                end
            end

            // Step 5: Pass intermediate registers to the next stage
            if (stage < STAGES-1) begin
                always @(posedge clk or posedge rst) begin
                    if (rst) begin
                        // Initialize next stage registers on reset
                        pipeline_reg_A[stage+1] <= 0;
                        pipeline_reg_B[stage+1] <= 0;
                    end else begin
                        // Pass current stage values to the next stage
                        pipeline_reg_A[stage+1] <= pipeline_reg_A[stage];
                        pipeline_reg_B[stage+1] <= pipeline_reg_B[stage];
                    end
                end
            end
        end
    endgenerate

    // Step 6: Output logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Clear outputs on reset
            sum <= 0;
            cout <= 0;
        end else begin
            // Combine pipeline sums for final output
            sum <= {pipeline_reg_sum[3][31:24], pipeline_reg_sum[2][23:16], pipeline_reg_sum[1][15:8], pipeline_reg_sum[0][7:0]};
            cout <= carry[STAGES];
        end
    end

endmodule
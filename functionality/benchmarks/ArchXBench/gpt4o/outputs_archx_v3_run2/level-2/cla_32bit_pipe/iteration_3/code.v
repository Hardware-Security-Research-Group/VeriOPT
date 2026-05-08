`timescale 1ns/1ps

// Helper module for 8-bit Carry Lookahead Adder Stage
module cla_stage_8bit(
    input [7:0] A,
    input [7:0] B,
    input cin,
    output [7:0] sum,
    output cout
);
    wire [7:0] P, G;
    wire [8:0] carry; // carry[0] is cin

    // Compute Propagate (P) and Generate (G) signals
    assign P = A ^ B; // Propagate
    assign G = A & B; // Generate

    // Compute carries using CLA logic
    assign carry[0] = cin;
    assign carry[1] = G[0] | (P[0] & carry[0]);
    assign carry[2] = G[1] | (P[1] & carry[1]);
    assign carry[3] = G[2] | (P[2] & carry[2]);
    assign carry[4] = G[3] | (P[3] & carry[3]);
    assign carry[5] = G[4] | (P[4] & carry[4]);
    assign carry[6] = G[5] | (P[5] & carry[5]);
    assign carry[7] = G[6] | (P[6] & carry[6]);
    assign carry[8] = G[7] | (P[7] & carry[7]);

    // Calculate partial sum
    assign sum = P ^ carry[7:0];
    assign cout = carry[8];
endmodule

// Main module for Pipelined 32-bit CLA Adder
module pipelined_cla_32bit(
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input cin,
    output reg [31:0] sum,
    output reg cout
);
    // Declare pipeline registers
    reg [31:0] A_reg[0:3];
    reg [31:0] B_reg[0:3];
    reg cin_reg[0:3]; // Changed to array to track carry-in for each stage
    reg [31:0] sum_reg[0:3];
    reg cout_reg[0:3]; // Changed to array to track carry-out of each stage

    // Intermediate wires for connecting stages
    wire [7:0] stage_sum[0:3];
    wire stage_cout[0:3];

    // Initialize pipeline registers and carry logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Properly reset all pipeline registers
            A_reg[0] <= 32'b0;
            B_reg[0] <= 32'b0;
            cin_reg[0] <= 1'b0;
            A_reg[1] <= 32'b0;
            B_reg[1] <= 32'b0;
            cin_reg[1] <= 1'b0;
            A_reg[2] <= 32'b0;
            B_reg[2] <= 32'b0;
            cin_reg[2] <= 1'b0;
            A_reg[3] <= 32'b0;
            B_reg[3] <= 32'b0;
            cin_reg[3] <= 1'b0;
            sum_reg[0] <= 32'b0;
            sum_reg[1] <= 32'b0;
            sum_reg[2] <= 32'b0;
            sum_reg[3] <= 32'b0;
            cout_reg <= 4'b0;
        end else begin
            // Shift pipeline registers for next data
            A_reg[0] <= A;
            B_reg[0] <= B;
            cin_reg[0] <= cin;
            A_reg[1] <= A_reg[0];
            B_reg[1] <= B_reg[0];
            cin_reg[1] <= stage_cout[0];
            A_reg[2] <= A_reg[1];
            B_reg[2] <= B_reg[1];
            cin_reg[2] <= stage_cout[1];
            A_reg[3] <= A_reg[2];
            B_reg[3] <= B_reg[2];
            cin_reg[3] <= stage_cout[2];

            // Correctly combine sum outputs for each stage
            sum_reg[0][7:0] <= stage_sum[0];
            sum_reg[1][15:8] <= stage_sum[1];
            sum_reg[2][23:16] <= stage_sum[2];
            sum_reg[3][31:24] <= stage_sum[3];
            cout_reg[3:0] <= {stage_cout[3], stage_cout[2], stage_cout[1], stage_cout[0]};
        end
    end

    // Instantiate CLA stages
    // First pipeline stage
    cla_stage_8bit stage0 (
        .A(A_reg[0][7:0]),
        .B(B_reg[0][7:0]),
        .cin(cin_reg[0]),
        .sum(stage_sum[0]),
        .cout(stage_cout[0])
    );

    // Intermediate pipeline stages
    cla_stage_8bit stage1 (
        .A(A_reg[1][15:8]),
        .B(B_reg[1][15:8]),
        .cin(cin_reg[1]),
        .sum(stage_sum[1]),
        .cout(stage_cout[1])
    );

    cla_stage_8bit stage2 (
        .A(A_reg[2][23:16]),
        .B(B_reg[2][23:16]),
        .cin(cin_reg[2]),
        .sum(stage_sum[2]),
        .cout(stage_cout[2])
    );

    // Final pipeline stage logic
    cla_stage_8bit stage3 (
        .A(A_reg[3][31:24]),
        .B(B_reg[3][31:24]),
        .cin(cin_reg[3]),
        .sum(stage_sum[3]),
        .cout(stage_cout[3])
    );

    // Assign outputs
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum <= 32'b0;
            cout <= 1'b0;
        end else begin
            sum <= {sum_reg[3][31:24], sum_reg[2][23:16], sum_reg[1][15:8], sum_reg[0][7:0]};
            cout <= stage_cout[3]; // Use the final stage's carry out for cout
        end
    end
endmodule
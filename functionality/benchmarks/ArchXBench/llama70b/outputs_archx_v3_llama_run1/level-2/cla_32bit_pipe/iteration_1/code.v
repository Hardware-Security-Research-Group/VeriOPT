// Step 2: Carry Lookahead Adder (CLA) Stage Design
module cla_stage(
    input [7:0] a,
    input [7:0] b,
    input cin,
    output [7:0] sum,
    output cout,
    output p,
    output g
);
    // Step 2: Implement the CLA stage logic
    assign sum = a + b + cin;
    assign cout = (a[7] & b[7]) | (a[7] & cin) | (b[7] & cin);
    assign p = a[7] ^ b[7];
    assign g = a[7] & b[7];
endmodule

// Step 1: Module Declaration and Port Definition
module pipelined_cla_32bit(
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input cin,
    output reg [31:0] sum,
    output reg cout
);
    // Step 3: Pipelining and Stage Instantiation
    reg [7:0] stage1_sum, stage2_sum, stage3_sum, stage4_sum;
    reg stage1_cout, stage2_cout, stage3_cout, stage4_cout;
    reg stage1_p, stage2_p, stage3_p, stage4_p;
    reg stage1_g, stage2_g, stage3_g, stage4_g;

    // Step 4: Pipeline Register Implementation
    reg [7:0] stage1_sum_reg, stage2_sum_reg, stage3_sum_reg, stage4_sum_reg;
    reg stage1_cout_reg, stage2_cout_reg, stage3_cout_reg, stage4_cout_reg;
    reg stage1_p_reg, stage2_p_reg, stage3_p_reg, stage4_p_reg;
    reg stage1_g_reg, stage2_g_reg, stage3_g_reg, stage4_g_reg;

    // Fix: Moved the cla_stage module outside the pipelined_cla_32bit module
    // and added comments to explain the purpose of each stage
    // Step 4: Pipeline Register Implementation
    always @(posedge clk or negedge rst) begin
        // Step 7: Reset and Initialization
        if (!rst) begin
            stage1_sum_reg <= 8'd0;
            stage2_sum_reg <= 8'd0;
            stage3_sum_reg <= 8'd0;
            stage4_sum_reg <= 8'd0;
            stage1_cout_reg <= 1'd0;
            stage2_cout_reg <= 1'd0;
            stage3_cout_reg <= 1'd0;
            stage4_cout_reg <= 1'd0;
            stage1_p_reg <= 1'd0;
            stage2_p_reg <= 1'd0;
            stage3_p_reg <= 1'd0;
            stage4_p_reg <= 1'd0;
            stage1_g_reg <= 1'd0;
            stage2_g_reg <= 1'd0;
            stage3_g_reg <= 1'd0;
            stage4_g_reg <= 1'd0;
        end else begin
            // Step 4: Pipeline Register Implementation
            stage1_sum_reg <= stage1_sum;
            stage2_sum_reg <= stage2_sum;
            stage3_sum_reg <= stage3_sum;
            stage4_sum_reg <= stage4_sum;
            stage1_cout_reg <= stage1_cout;
            stage2_cout_reg <= stage2_cout;
            stage3_cout_reg <= stage3_cout;
            stage4_cout_reg <= stage4_cout;
            stage1_p_reg <= stage1_p;
            stage2_p_reg <= stage2_p;
            stage3_p_reg <= stage3_p;
            stage4_p_reg <= stage4_p;
            stage1_g_reg <= stage1_g;
            stage2_g_reg <= stage2_g;
            stage3_g_reg <= stage3_g;
            stage4_g_reg <= stage4_g;
        end
    end

    // Step 5: Carry Lookahead Logic
    cla_stage stage1(.a(A[7:0]), .b(B[7:0]), .cin(cin), .sum(stage1_sum), .cout(stage1_cout), .p(stage1_p), .g(stage1_g));
    cla_stage stage2(.a(A[15:8]), .b(B[15:8]), .cin(stage1_cout_reg), .sum(stage2_sum), .cout(stage2_cout), .p(stage2_p), .g(stage2_g));
    cla_stage stage3(.a(A[23:16]), .b(B[23:16]), .cin(stage2_cout_reg), .sum(stage3_sum), .cout(stage3_cout), .p(stage3_p), .g(stage3_g));
    cla_stage stage4(.a(A[31:24]), .b(B[31:24]), .cin(stage3_cout_reg), .sum(stage4_sum), .cout(stage4_cout), .p(stage4_p), .g(stage4_g));

    // Step 6: Final Stage and Output Generation
    always @(posedge clk or negedge rst) begin
        // Step 7: Reset and Initialization
        if (!rst) begin
            sum <= 32'd0;
            cout <= 1'd0;
        end else begin
            // Step 6: Final Stage and Output Generation
            sum <= {stage4_sum_reg, stage3_sum_reg, stage2_sum_reg, stage1_sum_reg};
            cout <= stage4_cout_reg;
        end
    end

    // Step 8: Timing and Delay Optimization
    // No additional optimization needed, as the design is already pipelined and has balanced stage delays.
endmodule
// Step 1: Helper module for a full adder
module full_adder(a, b, c_in, sum, c_out);
    input a, b, c_in;
    output sum, c_out;
    
    assign sum = a ^ b ^ c_in;
    assign c_out = (a & b) | (a & c_in) | (b & c_in);
endmodule

// Step 2: Helper module for a carry-save adder (CSA)
module csa(a, b, c, sum, c_out);
    input [1:0] a, b, c;
    output [1:0] sum, c_out;
    
    wire s0, s1, c0, c1;
    
    full_adder fa0(a[0], b[0], c[0], s0, c0);
    full_adder fa1(a[1], b[1], c[1], s1, c1);
    
    assign sum[0] = s0;
    assign sum[1] = s1;
    assign c_out[0] = c0;
    assign c_out[1] = c1;
endmodule

// Step 3: Helper module for a ripple carry adder (RCA)
module rca(a, b, c_in, sum, c_out);
    input [31:0] a, b;
    input c_in;
    output [31:0] sum;
    output c_out;
    
    wire [30:0] c;
    
    full_adder fa0(a[0], b[0], c_in, sum[0], c[0]);
    genvar i;
    generate
        for (i = 1; i < 32; i++) begin
            full_adder fa(a[i], b[i], c[i-1], sum[i], c[i]);
        end
    endgenerate
    
    assign c_out = c[31];
endmodule

// Step 4: Dadda Tree module
module dadda_tree(partial_products, sum, c_out);
    input [31:0] partial_products;
    output [31:0] sum;
    output c_out;
    
    // Dadda reduction stages
    wire [31:0] stage1_sum, stage1_c_out;
    wire [31:0] stage2_sum, stage2_c_out;
    wire [31:0] stage3_sum, stage3_c_out;
    
    // First reduction stage
    csa csa0(partial_products[3:2], partial_products[1:0], 2'b00, stage1_sum[1:0], stage1_c_out[1:0]);
    csa csa1(partial_products[7:6], partial_products[5:4], 2'b00, stage1_sum[3:2], stage1_c_out[3:2]);
    csa csa2(partial_products[11:10], partial_products[9:8], 2'b00, stage1_sum[5:4], stage1_c_out[5:4]);
    csa csa3(partial_products[15:14], partial_products[13:12], 2'b00, stage1_sum[7:6], stage1_c_out[7:6]);
    
    // Second reduction stage
    csa csa4(stage1_sum[7:6], stage1_sum[5:4], 2'b00, stage2_sum[5:4], stage2_c_out[5:4]);
    csa csa5(stage1_sum[3:2], stage1_sum[1:0], 2'b00, stage2_sum[1:0], stage2_c_out[1:0]);
    
    // Third reduction stage
    csa csa6(stage2_sum[5:4], stage2_sum[1:0], 2'b00, stage3_sum[3:0], stage3_c_out[3:0]);
    
    // Final reduction to 2 rows
    assign sum = {stage3_sum, {28{1'b0}}};
    assign c_out = stage3_c_out[3];
endmodule

// Step 5: Pipelined Dadda Multiplier module
module dadda_mult #(
    parameter WIDTH = 16,
    parameter PIPELINED = 1
) (
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input valid_in,
    output [2*WIDTH-1:0] product,
    output valid_out,
    output done
);
    
    // Step 6: Declare Module and Parameters
    // (Already done in the module declaration)
    
    // Step 7: Generate Partial Products
    wire [WIDTH-1:0] partial_products [WIDTH-1:0];
    genvar i, j;
    generate
        for (i = 0; i < WIDTH; i++) begin
            for (j = 0; j < WIDTH; j++) begin
                assign partial_products[i][j] = a[i] & b[j];
            end
        end
    endgenerate
    
    // Step 8: Implement Dadda Tree
    wire [31:0] dadda_sum;
    wire dadda_c_out;
    dadda_tree dadda_tree_inst(partial_products, dadda_sum, dadda_c_out);
    
    // Step 9: Final Carry-Propagate Adder
    wire [31:0] final_sum;
    rca rca_inst(dadda_sum, {32{1'b0}}, 1'b0, final_sum, final_sum[31]);
    
    // Step 10: Pipelining
    reg [31:0] pipeline_reg1, pipeline_reg2;
    reg valid_out_reg;
    reg done_reg;
    always @(posedge clk or negedge rst) begin
        if (~rst) begin
            pipeline_reg1 <= {32{1'b0}};
            pipeline_reg2 <= {32{1'b0}};
            valid_out_reg <= 1'b0;
            done_reg <= 1'b0;
        end else if (valid_in) begin
            pipeline_reg1 <= final_sum;
            pipeline_reg2 <= pipeline_reg1;
            valid_out_reg <= 1'b1;
            done_reg <= 1'b1;
        end else begin
            valid_out_reg <= 1'b0;
            done_reg <= 1'b0;
        end
    end
    
    // Step 11: Control Logic and Valid Signal Handling
    // (Already handled in the always block)
    
    // Step 12: Reset and Initialization
    // (Already handled in the always block)
    
    // Step 13: Parameterization and Flexibility
    // (Already handled in the module declaration)
    
    assign product = {pipeline_reg2[31:16], pipeline_reg2[15:0]};
    assign valid_out = valid_out_reg;
    assign done = done_reg;
endmodule
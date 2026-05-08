// Helper module: full adder
module full_adder(a, b, cin, sum, cout);
    input [7:0] a, b;
    input cin;
    output [7:0] sum;
    output cout;

    assign sum = a + b + cin;
    assign cout = (a[7] & b[7]) | (a[7] & cin) | (b[7] & cin);
endmodule

// Step 1: Define the module and its ports
module pipelined_rca_32bit(
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input cin,
    output reg [31:0] sum,
    output reg cout
);

// Step 2: Divide the 32-bit addition into four pipeline stages
// Define the stage boundaries
wire [7:0] stage1_A, stage1_B;
wire [7:0] stage2_A, stage2_B;
wire [7:0] stage3_A, stage3_B;
wire [7:0] stage4_A, stage4_B;

assign stage1_A = A[7:0];  // Step 2: Divide the 32-bit addition into four pipeline stages
assign stage1_B = B[7:0];
assign stage2_A = A[15:8];
assign stage2_B = B[15:8];
assign stage3_A = A[23:16];
assign stage3_B = B[23:16];
assign stage4_A = A[31:24];
assign stage4_B = B[31:24];

// Step 3: Design the ripple carry adder for each stage
// Define the ripple carry adder for each stage
wire [7:0] stage1_sum, stage2_sum, stage3_sum, stage4_sum;
wire stage1_cout, stage2_cout, stage3_cout, stage4_cout;  // Define the stage4_cout signal

full_adder fa_stage1(stage1_A, stage1_B, cin, stage1_sum, stage1_cout);  // Step 3: Design the ripple carry adder for each stage
full_adder fa_stage2(stage2_A, stage2_B, stage1_cout, stage2_sum, stage2_cout);
full_adder fa_stage3(stage3_A, stage3_B, stage2_cout, stage3_sum, stage3_cout);
full_adder fa_stage4(stage4_A, stage4_B, stage3_cout, stage4_sum, stage4_cout);  // Connect the stage4_cout signal

// Step 4: Insert pipeline registers between stages
reg [7:0] stage1_sum_reg, stage2_sum_reg, stage3_sum_reg, stage4_sum_reg;  // Step 4: Insert pipeline registers between stages
reg stage1_cout_reg, stage2_cout_reg, stage3_cout_reg, stage4_cout_reg;  // Define the stage4_cout_reg signal

// Separate always blocks for each stage
always @(posedge clk) begin
    if (!rst) begin
        // Reset the pipeline registers for stage 1
        stage1_sum_reg <= 0;
        stage1_cout_reg <= 0;
    end else begin
        // Update the pipeline registers for stage 1
        stage1_sum_reg <= stage1_sum;
        stage1_cout_reg <= stage1_cout;
    end
end

always @(posedge clk) begin
    if (!rst) begin
        // Reset the pipeline registers for stage 2
        stage2_sum_reg <= 0;
        stage2_cout_reg <= 0;
    end else begin
        // Update the pipeline registers for stage 2
        stage2_sum_reg <= stage2_sum;
        stage2_cout_reg <= stage2_cout;
    end
end

always @(posedge clk) begin
    if (!rst) begin
        // Reset the pipeline registers for stage 3
        stage3_sum_reg <= 0;
        stage3_cout_reg <= 0;
    end else begin
        // Update the pipeline registers for stage 3
        stage3_sum_reg <= stage3_sum;
        stage3_cout_reg <= stage3_cout;
    end
end

always @(posedge clk) begin
    if (!rst) begin
        // Reset the pipeline registers for stage 4
        stage4_sum_reg <= 0;
        stage4_cout_reg <= 0;
    end else begin
        // Update the pipeline registers for stage 4
        stage4_sum_reg <= stage4_sum;
        stage4_cout_reg <= stage4_cout;
    end
end

// Separate always block for output signals
always @(posedge clk) begin
    if (!rst) begin
        // Reset the output signals
        sum <= 0;
        cout <= 0;
    end else begin
        // Update the output signals
        sum <= {stage4_sum_reg, stage3_sum_reg, stage2_sum_reg, stage1_sum_reg};
        cout <= stage4_cout_reg;
    end
end

endmodule
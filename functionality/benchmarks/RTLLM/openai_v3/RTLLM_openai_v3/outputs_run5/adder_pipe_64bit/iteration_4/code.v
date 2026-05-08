// Ripple Carry Adder Helper Module
module ripple_carry_adder_64bit(
    input [63:0] a,
    input [63:0] b,
    input cin,
    output [63:0] sum,
    output cout
);
    wire [64:0] carry;
    assign carry[0] = cin;
    
    genvar i;
    generate
        for (i = 0; i < 64; i = i + 1) begin: adder_stage
            assign {carry[i+1], sum[i]} = a[i] + b[i] + carry[i];
        end
    endgenerate
    
    assign cout = carry[64];
endmodule

// Main Adder Pipeline Module
module adder_pipe_64bit #(
    parameter WIDTH = 64, // Fix: Ensure parameter WIDTH is defined for data width
    parameter DEPTH = 16  // Fix: Ensure parameter DEPTH is defined for pipeline depth
)(
    input clk,
    input rst_n,
    input i_en,
    input [WIDTH-1:0] adda,
    input [WIDTH-1:0] addb,
    output reg [WIDTH:0] result,
    output reg o_en
);

    // Declare pipeline registers
    reg [WIDTH-1:0] pipeline_adda [2:0];
    reg [WIDTH-1:0] pipeline_addb [2:0];
    reg [WIDTH-1:0] sum_stage [2:0];
    reg carry_stage [2:0];
    reg o_en_stage [2:0];

    // Implement pipeline registers logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            pipeline_adda[0] <= {WIDTH{1'b0}};
            pipeline_adda[1] <= {WIDTH{1'b0}};
            pipeline_adda[2] <= {WIDTH{1'b0}};
            pipeline_addb[0] <= {WIDTH{1'b0}};
            pipeline_addb[1] <= {WIDTH{1'b0}};
            pipeline_addb[2] <= {WIDTH{1'b0}};
            o_en_stage[0] <= 1'b0;
            o_en_stage[1] <= 1'b0;
            o_en_stage[2] <= 1'b0;
        end else begin
            pipeline_adda[0] <= adda;
            pipeline_adda[1] <= pipeline_adda[0];
            pipeline_adda[2] <= pipeline_adda[1];
            pipeline_addb[0] <= addb;
            pipeline_addb[1] <= pipeline_addb[0];
            pipeline_addb[2] <= pipeline_addb[1];
            o_en_stage[0] <= i_en;
            o_en_stage[1] <= o_en_stage[0];
            o_en_stage[2] <= o_en_stage[1];
        end
    end

    // Calculate sum and carry for each pipeline stage
    wire [WIDTH-1:0] temp_sum_stage0, temp_sum_stage1, temp_sum_stage2;
    wire temp_carry_stage0, temp_carry_stage1, temp_carry_stage2;

    // Stage 0 Calculation
    ripple_carry_adder_64bit adder_stage_0 (
        .a(pipeline_adda[0]),
        .b(pipeline_addb[0]),
        .cin(0),
        .sum(temp_sum_stage0),
        .cout(temp_carry_stage0)
    );

    // Stage 1 Calculation
    ripple_carry_adder_64bit adder_stage_1 (
        .a(pipeline_adda[1]),
        .b(pipeline_addb[1]),
        .cin(carry_stage[0]),
        .sum(temp_sum_stage1),
        .cout(temp_carry_stage1)
    );

    // Stage 2 Calculation
    ripple_carry_adder_64bit adder_stage_2 (
        .a(pipeline_adda[2]),
        .b(pipeline_addb[2]),
        .cin(carry_stage[1]),
        .sum(temp_sum_stage2),
        .cout(temp_carry_stage2)
    );

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sum_stage[0] <= {WIDTH{1'b0}};
            carry_stage[0] <= 1'b0;
            sum_stage[1] <= {WIDTH{1'b0}};
            carry_stage[1] <= 1'b0;
            sum_stage[2] <= {WIDTH{1'b0}};
            carry_stage[2] <= 1'b0;
        end else begin
            sum_stage[0] <= temp_sum_stage0;
            carry_stage[0] <= temp_carry_stage0;
            sum_stage[1] <= temp_sum_stage1;
            carry_stage[1] <= temp_carry_stage1;
            sum_stage[2] <= temp_sum_stage2;
            carry_stage[2] <= temp_carry_stage2;
        end
    end

    // Update the final result
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            result <= {(WIDTH+1){1'b0}};
        end else begin
            result <= {carry_stage[2], sum_stage[2]};
        end
    end

    // Implement the output enable logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            o_en <= 1'b0;
        end else begin
            o_en <= o_en_stage[2];
        end
    end

endmodule
module fp_mult_pipeline #(
    parameter LATENCY = 5
) (
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input valid_in,
    output [31:0] result,
    output valid_out
);

// Step 1: Input Unpacking and Special Case Detection
reg [31:0] a_reg, b_reg;
reg sign_a, sign_b;
reg [7:0] exp_a, exp_b;
reg [22:0] mant_a, mant_b;
reg zero_a, zero_b, inf_a, inf_b, nan_a, nan_b;

always @(posedge clk or negedge rst) begin
    if (~rst) begin
        a_reg <= 32'd0;
        b_reg <= 32'd0;
        sign_a <= 1'b0;
        sign_b <= 1'b0;
        exp_a <= 8'd0;
        exp_b <= 8'd0;
        mant_a <= 23'd0;
        mant_b <= 23'd0;
        zero_a <= 1'b0;
        zero_b <= 1'b0;
        inf_a <= 1'b0;
        inf_b <= 1'b0;
        nan_a <= 1'b0;
        nan_b <= 1'b0;
    end else begin
        a_reg <= a;
        b_reg <= b;
        sign_a <= a[31];
        sign_b <= b[31];
        exp_a <= a[30:23];
        exp_b <= b[30:23];
        mant_a <= a[22:0];
        mant_b <= b[22:0];
        zero_a <= (exp_a == 8'd0 && mant_a == 23'd0);
        zero_b <= (exp_b == 8'd0 && mant_b == 23'd0);
        inf_a <= (exp_a == 8'd255 && mant_a == 23'd0);
        inf_b <= (exp_b == 8'd255 && mant_b == 23'd0);
        nan_a <= (exp_a == 8'd255 && mant_a != 23'd0);
        nan_b <= (exp_b == 8'd255 && mant_b != 23'd0);
    end
end

// Step 2: Exponent Calculation
reg [7:0] exp_result;
reg [22:0] mant_result;

always @(posedge clk) begin
    if (zero_a || zero_b) begin
        exp_result <= 8'd0;
        mant_result <= 23'd0;
    end else if (inf_a || inf_b) begin
        exp_result <= 8'd255;
        mant_result <= 23'd0;
    end else if (nan_a || nan_b) begin
        exp_result <= 8'd255;
        mant_result <= 23'd1;
    end else begin
        exp_result <= exp_a + exp_b - 127;
        mant_result <= {1'b1, mant_a} * {1'b1, mant_b};
    end
end

// Step 3: Mantissa Multiplication and Normalization
reg [47:0] product;
reg [22:0] normalized_mant;
reg [7:0] normalized_exp;

always @(posedge clk) begin
    product <= {1'b1, mant_a} * {1'b1, mant_b};
    if (product[47]) begin
        normalized_mant <= product[46:24];
        normalized_exp <= exp_result + 1;
    end else begin
        normalized_mant <= product[45:23];
        normalized_exp <= exp_result;
    end
end

// Step 4: Rounding and Overflow/Underflow Detection
reg [22:0] rounded_mant;
reg [7:0] rounded_exp;
reg overflow, underflow;

always @(posedge clk) begin
    if (normalized_mant[22]) begin
        rounded_mant <= normalized_mant + 1;
        rounded_exp <= normalized_exp;
    end else begin
        rounded_mant <= normalized_mant;
        rounded_exp <= normalized_exp;
    end
    overflow <= (rounded_exp == 8'd255);
    underflow <= (rounded_exp == 8'd0);
end

// Step 5: Special Case Handling and Result Packing
reg [31:0] result_reg;
reg valid_out_reg;

always @(posedge clk) begin
    if (overflow) begin
        result_reg <= {sign_a ^ sign_b, 8'd255, 23'd0};
    end else if (underflow) begin
        result_reg <= {sign_a ^ sign_b, 8'd0, 23'd0};
    end else if (nan_a || nan_b) begin
        result_reg <= {sign_a ^ sign_b, 8'd255, 23'd1};
    end else if (inf_a || inf_b) begin
        result_reg <= {sign_a ^ sign_b, 8'd255, 23'd0};
    end else begin
        result_reg <= {sign_a ^ sign_b, rounded_exp, rounded_mant};
    end
    valid_out_reg <= valid_in;
end

// Step 6: Pipeline Implementation
reg [31:0] stage1_result, stage2_result, stage3_result, stage4_result;
reg valid1, valid2, valid3, valid4;

// Fix: Use non-blocking assignment operator (<=) in always block
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        stage1_result <= 32'd0;
        stage2_result <= 32'd0;
        stage3_result <= 32'd0;
        stage4_result <= 32'd0;
        valid1 <= 1'b0;
        valid2 <= 1'b0;
        valid3 <= 1'b0;
        valid4 <= 1'b0;
    end else begin
        // Fix: Assign values to stage1_result, stage2_result, stage3_result, stage4_result
        stage1_result <= result_reg;
        stage2_result <= stage1_result;
        stage3_result <= stage2_result;
        stage4_result <= stage3_result;
        valid1 <= valid_out_reg;
        valid2 <= valid1;
        valid3 <= valid2;
        valid4 <= valid3;
    end
end

// Step 7: Valid Signal Propagation
// Fix: Use blocking assignment operator (=) in continuous assignment
assign result = stage4_result; // Fix: Changed <= to =
assign valid_out = valid4; // Fix: Changed <= to =

endmodule
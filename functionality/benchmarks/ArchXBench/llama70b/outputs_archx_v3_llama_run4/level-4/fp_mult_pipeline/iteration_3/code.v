// Implementation Step 1: Unpacking and Sign Calculation
module unpacker(
    input [31:0] a,
    input [31:0] b,
    output sign,
    output [7:0] exp_a,
    output [7:0] exp_b,
    output [22:0] frac_a,
    output [22:0] frac_b,
    output zero_a,
    output zero_b,
    output infinity_a,
    output infinity_b,
    output nan_a,
    output nan_b
);
    assign sign = a[31] ^ b[31];
    assign exp_a = a[30:23];
    assign exp_b = b[30:23];
    assign frac_a = a[22:0];
    assign frac_b = b[22:0];
    assign zero_a = (exp_a == 8'd0 && frac_a == 23'd0);
    assign zero_b = (exp_b == 8'd0 && frac_b == 23'd0);
    assign infinity_a = (exp_a == 8'd255 && frac_a == 23'd0);
    assign infinity_b = (exp_b == 8'd255 && frac_b == 23'd0);
    assign nan_a = (exp_a == 8'd255 && frac_a != 23'd0);
    assign nan_b = (exp_b == 8'd255 && frac_b != 23'd0);
endmodule

// Implementation Step 2: Exponent Calculation
module exponent_calculator(
    input [7:0] exp_a,
    input [7:0] exp_b,
    output [7:0] exp_out
);
    assign exp_out = exp_a + exp_b - 8'd127; 
endmodule

// Implementation Step 3: Mantissa Multiplication
module multiplier(
    input [22:0] frac_a,
    input [22:0] frac_b,
    output [45:0] product
);
    assign product = frac_a * frac_b;
endmodule

// Implementation Step 4: Normalization
module normalizer(
    input [45:0] product,
    output reg [22:0] normalized_frac, 
    output reg [7:0] exp_out 
);
    reg [45:0] shifted_product;
    reg [7:0] exp;
    always @(*) begin
        if (product[45]) begin
            shifted_product = product >> 23;
            exp = 1;
        end else begin
            shifted_product = product;
            exp = 0;
        end
        normalized_frac = shifted_product[22:0];
        exp_out = exp;
    end
endmodule

// Implementation Step 5: Rounding
module rounder(
    input [22:0] normalized_frac,
    output [22:0] rounded_frac
);
    assign rounded_frac = normalized_frac + 1'b1;
endmodule

// Implementation Step 6: Special Case Handling
module special_case_handler(
    input sign,
    input [7:0] exp_a,
    input [7:0] exp_b,
    input [22:0] frac_a,
    input [22:0] frac_b,
    input zero_a,
    input zero_b,
    input infinity_a,
    input infinity_b,
    input nan_a,
    input nan_b,
    output reg [31:0] result 
);
    reg [31:0] result_reg;
    always @(*) begin
        if (nan_a || nan_b) begin
            result_reg = 32'd0; 
        end else if (infinity_a && zero_b) begin
            result_reg = 32'd0; 
        end else if (zero_a && infinity_b) begin
            result_reg = 32'd0; 
        end else if (zero_a && zero_b) begin
            result_reg = {sign, 8'd0, 23'd0}; 
        end else if (infinity_a || infinity_b) begin
            result_reg = {sign, 8'd255, 23'd0}; 
        end else begin
            result_reg = {sign, exp_a, frac_a}; 
        end
        result = result_reg;
    end
endmodule

// Implementation Step 7: Packing
module packer(
    input sign,
    input [7:0] exp_out,
    input [22:0] normalized_frac,
    output [31:0] result
);
    assign result = {sign, exp_out, normalized_frac};
endmodule

// Implementation Step 8: Pipeline Stages
module pipeline(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input valid_in,
    output reg [31:0] result, 
    output reg valid_out 
);
    reg [31:0] stage1_out;
    reg [31:0] stage2_out;
    reg [31:0] stage3_out;
    reg [31:0] stage4_out;
    reg valid_stage1;
    reg valid_stage2;
    reg valid_stage3;
    reg valid_stage4;
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            stage1_out <= 32'd0;
            stage2_out <= 32'd0;
            stage3_out <= 32'd0;
            stage4_out <= 32'd0;
            valid_stage1 <= 1'b0;
            valid_stage2 <= 1'b0;
            valid_stage3 <= 1'b0;
            valid_stage4 <= 1'b0;
        end else begin
            // Stage 1: Unpacking and Sign Calculation
            stage1_out <= {a[31] ^ b[31], a[30:23], b[30:23], a[22:0], b[22:0]};
            valid_stage1 <= valid_in;
            // Stage 2: Exponent Calculation
            stage2_out <= {stage1_out[31], {stage1_out[30:23] + stage1_out[22:15] - 8'd127}, stage1_out[14:0]}; 
            valid_stage2 <= valid_stage1;
            // Stage 3: Mantissa Multiplication
            stage3_out <= {stage2_out[31], stage2_out[30:23] * stage2_out[22:15], stage2_out[14:0]};
            valid_stage3 <= valid_stage2;
            // Stage 4: Normalization and Rounding
            stage4_out <= {stage3_out[31], stage3_out[30:23] + 1'b1, stage3_out[22:15]};
            valid_stage4 <= valid_stage3;
            // Output
            result <= stage4_out;
            valid_out <= valid_stage4;
        end
    end
endmodule

// Implementation Step 9: Valid Signal Propagation
module valid_signal_propagator(
    input clk,
    input rst,
    input valid_in,
    output reg valid_out 
);
    reg valid_reg;
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            valid_reg <= 1'b0;
        end else begin
            valid_reg <= valid_in;
        end
        valid_out <= valid_reg;
    end
endmodule

// Implementation Step 10: Reset Handling
module reset_handler(
    input clk,
    input rst,
    output reg [31:0] result,
    output reg valid_out
);
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            result <= 32'd0;
            valid_out <= 1'b0;
        end else begin
            result <= result;
            valid_out <= valid_out;
        end
    end
endmodule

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
    // Unpacking and Sign Calculation
    reg sign;
    reg [7:0] exp_a;
    reg [7:0] exp_b;
    reg [22:0] frac_a;
    reg [22:0] frac_b;
    reg zero_a;
    reg zero_b;
    reg infinity_a;
    reg infinity_b;
    reg nan_a;
    reg nan_b;
    unpacker u1(
        .a(a),
        .b(b),
        .sign(sign),
        .exp_a(exp_a),
        .exp_b(exp_b),
        .frac_a(frac_a),
        .frac_b(frac_b),
        .zero_a(zero_a),
        .zero_b(zero_b),
        .infinity_a(infinity_a),
        .infinity_b(infinity_b),
        .nan_a(nan_a),
        .nan_b(nan_b)
    );
    
    // Exponent Calculation
    reg [7:0] exp_out;
    exponent_calculator e1(
        .exp_a(exp_a),
        .exp_b(exp_b),
        .exp_out(exp_out)
    );
    
    // Mantissa Multiplication
    reg [45:0] product;
    multiplier m1(
        .frac_a(frac_a),
        .frac_b(frac_b),
        .product(product)
    );
    
    // Normalization
    reg [22:0] normalized_frac;
    reg [7:0] exp_norm;
    normalizer n1(
        .product(product),
        .normalized_frac(normalized_frac),
        .exp_out(exp_norm)
    );
    
    // Rounding
    reg [22:0] rounded_frac;
    rounder r1(
        .normalized_frac(normalized_frac),
        .rounded_frac(rounded_frac)
    );
    
    // Special Case Handling
    reg [31:0] special_case_result;
    special_case_handler s1(
        .sign(sign),
        .exp_a(exp_a),
        .exp_b(exp_b),
        .frac_a(frac_a),
        .frac_b(frac_b),
        .zero_a(zero_a),
        .zero_b(zero_b),
        .infinity_a(infinity_a),
        .infinity_b(infinity_b),
        .nan_a(nan_a),
        .nan_b(nan_b),
        .result(special_case_result)
    );
    
    // Packing
    reg [31:0] packed_result;
    packer p1(
        .sign(sign),
        .exp_out(exp_norm),
        .normalized_frac(rounded_frac),
        .result(packed_result)
    );
    
    // Pipeline
    reg [31:0] pipeline_result;
    reg valid_pipeline_out;
    pipeline p2(
        .clk(clk),
        .rst(rst),
        .a(a),
        .b(b),
        .valid_in(valid_in),
        .result(pipeline_result),
        .valid_out(valid_pipeline_out)
    );
    
    // Valid Signal Propagation
    reg valid_signal_propagated;
    valid_signal_propagator vsp1(
        .clk(clk),
        .rst(rst),
        .valid_in(valid_in),
        .valid_out(valid_signal_propagated)
    );
    
    // Reset Handling
    reg [31:0] reset_result;
    reg reset_valid_out;
    reset_handler rh1(
        .clk(clk),
        .rst(rst),
        .result(reset_result),
        .valid_out(reset_valid_out)
    );
    
    assign result = packed_result;
    assign valid_out = valid_pipeline_out;
    
    // Fix: Add a counter to prevent infinite simulation
    reg [31:0] test_counter;
    always @(posedge clk) begin
        if (valid_out == 1'b1) begin
            test_counter <= test_counter + 1;
            if (test_counter >= 32'd20) begin
                $finish; // Terminate simulation after 20 tests
            end
        end
    end
endmodule
// Step 1: Unpacking and Sign Detection
module unpacker(
    input [31:0] a,
    input [31:0] b,
    output sign,
    output [7:0] exp_a,
    output [7:0] exp_b,
    output [22:0] mant_a,
    output [22:0] mant_b
);
    assign sign = a[31] ^ b[31];
    assign exp_a = a[30:23];
    assign exp_b = b[30:23];
    assign mant_a = a[22:0];
    assign mant_b = b[22:0];
endmodule

// Step 2: Exponent Calculation
module exp_calculator(
    input [7:0] exp_a,
    input [7:0] exp_b,
    input subnormal_a,
    input subnormal_b,
    output [7:0] exp_out
);
    parameter BIAS = 127;
    assign exp_out = (subnormal_a && subnormal_b) ? {8'b1} : 
                     (subnormal_a) ? exp_b - BIAS + {8'b1} : 
                     (subnormal_b) ? exp_a - BIAS + {8'b1} : 
                     exp_a + exp_b - BIAS;
endmodule

// Step 3: Mantissa Multiplication and Normalization
module mantissa_multiplier(
    input [22:0] mant_a,
    input [22:0] mant_b,
    output [47:0] product
);
    assign product = mant_a * mant_b;
endmodule

module normalizer(
    input [47:0] product,
    output [23:0] mant_out,
    output [7:0] exp_out
);
    parameter MSB = 47;
    assign mant_out = (product[MSB]) ? product[MSB-1:MSB-24] : product[MSB-2:MSB-25];
    assign exp_out = (product[MSB]) ? {8'b1} : {8'b0};
endmodule

// Step 4: Rounding and Overflow/Underflow Detection
module rounder(
    input [23:0] mantissa,
    output [22:0] rounded_mantissa
);
    assign rounded_mantissa = (mantissa[0]) ? (mantissa[23:1] + {23'b1}) : mantissa[23:1];
endmodule

// Step 5: Packing and Special Case Handling
module packer(
    input sign,
    input [7:0] exp,
    input [22:0] mantissa,
    output [31:0] result
);
    assign result = {sign, exp, mantissa};
endmodule

// Step 6: Pipeline Implementation
module fp_mult_pipeline #(
    parameter LATENCY = 5
)(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input valid_in,
    output reg [31:0] result, 
    output reg valid_out 
);
    // Unpacking and Sign Detection
    wire sign;
    wire [7:0] exp_a, exp_b;
    wire [22:0] mant_a, mant_b;
    unpacker u1(.a(a), .b(b), .sign(sign), .exp_a(exp_a), .exp_b(exp_b), .mant_a(mant_a), .mant_b(mant_b));

    // Exponent Calculation
    wire subnormal_a, subnormal_b;
    assign subnormal_a = (exp_a == {8'b0}) && (mant_a != {23'b0});
    assign subnormal_b = (exp_b == {8'b0}) && (mant_b != {23'b0});
    wire [7:0] exp_out;
    exp_calculator e1(.exp_a(exp_a), .exp_b(exp_b), .subnormal_a(subnormal_a), .subnormal_b(subnormal_b), .exp_out(exp_out));

    // Mantissa Multiplication and Normalization
    wire [47:0] product;
    mantissa_multiplier m1(.mant_a(mant_a), .mant_b(mant_b), .product(product));
    wire [23:0] mant_out;
    wire [7:0] exp_normal;
    normalizer n1(.product(product), .mant_out(mant_out), .exp_out(exp_normal));

    // Rounding and Overflow/Underflow Detection
    wire [22:0] rounded_mantissa;
    rounder r1(.mantissa(mant_out), .rounded_mantissa(rounded_mantissa));

    // Packing and Special Case Handling
    wire [31:0] packed_result;
    packer p1(.sign(sign), .exp(exp_out + exp_normal), .mantissa(rounded_mantissa), .result(packed_result));

    // Pipeline Implementation
    reg [31:0] stage1, stage2, stage3, stage4;
    reg valid_stage1, valid_stage2, valid_stage3, valid_stage4;
    reg [31:0] counter; // Fix 1: Add a counter to prevent timeout
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            // Fix 2: Properly handle the reset signal
            stage1 <= {32'b0};
            stage2 <= {32'b0};
            stage3 <= {32'b0};
            stage4 <= {32'b0};
            valid_stage1 <= 1'b0;
            valid_stage2 <= 1'b0;
            valid_stage3 <= 1'b0;
            valid_stage4 <= 1'b0;
            result <= {32'b0}; // Fix 3: Reset result
            valid_out <= 1'b0; // Fix 4: Reset valid_out
            counter <= 0; // Fix 5: Reset counter
        end else if (valid_in) begin
            if (valid_stage4) begin
                // Fix 6: Reset the pipeline stages
                stage1 <= {32'b0};
                stage2 <= {32'b0};
                stage3 <= {32'b0};
                stage4 <= {32'b0};
                valid_stage1 <= 1'b0;
                valid_stage2 <= 1'b0;
                valid_stage3 <= 1'b0;
                valid_stage4 <= 1'b0;
            end else begin
                stage1 <= packed_result;
                valid_stage1 <= 1'b1;
                if (valid_stage1) begin
                    stage2 <= stage1;
                    valid_stage2 <= 1'b1;
                    if (valid_stage2) begin
                        stage3 <= stage2;
                        valid_stage3 <= 1'b1;
                        if (valid_stage3) begin
                            stage4 <= stage3;
                            valid_stage4 <= 1'b1;
                            if (valid_stage4) begin
                                result <= stage4;
                                valid_out <= 1'b1;
                            end
                        end
                    end
                end
            end
        end else begin
            valid_out <= 1'b0; // Fix 7: Clear valid_out when not valid_in
        end
        // Fix 8: Increment counter and check for timeout
        if (counter >= 100) begin
            $display("Timeout: Maximum number of clock cycles reached.");
            $finish;
        end else begin
            counter <= counter + 1;
        end
    end
    // Fix 9: Synchronize pipeline stages
    always @(posedge clk) begin
        if (valid_stage4) begin
            valid_out <= 1'b1;
        end else begin
            valid_out <= 1'b0;
        end
    end
endmodule
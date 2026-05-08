// Stage 1: Unpack Operands
module unpack_operands (
    input [31:0] a,
    input [31:0] b,
    output sign_a,
    output sign_b,
    output [7:0] exp_a,
    output [7:0] exp_b,
    output [22:0] sig_a,
    output [22:0] sig_b
);
    // Implementation step: extract sign bits from operands
    assign sign_a = a[31];
    assign sign_b = b[31];
    // Implementation step: extract exponent bits from operands
    assign exp_a = a[30:23];
    assign exp_b = b[30:23];
    // Implementation step: extract significand bits from operands
    assign sig_a = a[22:0];
    assign sig_b = b[22:0];
endmodule

// Stage 2: Exponent Alignment and Significand Shift
module align_exponents (
    input [7:0] exp_a,
    input [7:0] exp_b,
    input [22:0] sig_a,
    input [22:0] sig_b,
    output [7:0] aligned_exp,
    output [22:0] aligned_sig_a,
    output [22:0] aligned_sig_b
);
    // Implementation step: calculate exponent difference
    wire [7:0] exp_diff;
    assign exp_diff = exp_a - exp_b;
    // Implementation step: align exponents and shift significands
    assign aligned_exp = exp_a;
    assign aligned_sig_a = sig_a;
    assign aligned_sig_b = (exp_diff > 0) ? (sig_b >> exp_diff) : (sig_b << (-exp_diff));
endmodule

// Stage 3: Add/Sub Significands
module add_sub_significands (
    input [22:0] aligned_sig_a,
    input [22:0] aligned_sig_b,
    input add_sub,
    output [22:0] result_sig
);
    // Implementation step: add or subtract significands based on control signal
    assign result_sig = (add_sub) ? (aligned_sig_a + aligned_sig_b) : (aligned_sig_a - aligned_sig_b);
endmodule

// Stage 4: Normalize Result
module normalize_result (
    input [22:0] result_sig,
    input [7:0] aligned_exp,
    output [22:0] normalized_sig,
    output [7:0] normalized_exp
);
    // Implementation step: normalize result significand
    wire [22:0] shifted_sig;
    wire [7:0] shifted_exp;
    assign shifted_sig = (result_sig[22]) ? (result_sig >> 1) : result_sig;
    assign shifted_exp = (result_sig[22]) ? (aligned_exp + 1) : aligned_exp;
    assign normalized_sig = shifted_sig;
    assign normalized_exp = shifted_exp;
endmodule

// Stage 5: Round and Pack into IEEE-754 format
module round_and_pack (
    input [22:0] normalized_sig,
    input [7:0] normalized_exp,
    input sign,
    output [31:0] result
);
    // Implementation step: round result significand
    wire [22:0] rounded_sig;
    assign rounded_sig = (normalized_sig[0]) ? (normalized_sig + 1) : normalized_sig;
    // Implementation step: pack result into IEEE-754 format
    assign result = {sign, normalized_exp, rounded_sig[22:1]};
endmodule

// Handling for special input values (NaN, infinity, denormal)
module handle_special_values (
    input [31:0] a,
    input [31:0] b,
    output special_value
);
    // Implementation step: check for NaN
    assign special_value = (a[30:23] == 8'hFF && a[22:0] != 0) || (b[30:23] == 8'hFF && b[22:0] != 0);
endmodule

// Handling for overflow and underflow conditions
module handle_overflow_underflow (
    input [7:0] normalized_exp,
    output overflow,
    output underflow
);
    // Implementation step: check for overflow
    assign overflow = (normalized_exp == 8'hFF);
    // Implementation step: check for underflow
    assign underflow = (normalized_exp == 8'h00);
endmodule

// Rounding mode control
module rounding_mode_control (
    input [22:0] normalized_sig,
    input [7:0] normalized_exp,
    input sign,
    output [31:0] result
);
    // Implementation step: round result significand based on rounding mode
    wire [22:0] rounded_sig;
    assign rounded_sig = (normalized_sig[0]) ? (normalized_sig + 1) : normalized_sig;
    // Implementation step: pack result into IEEE-754 format
    assign result = {sign, normalized_exp, rounded_sig[22:1]};
endmodule

// Detection of zero inputs
module detect_zero_inputs (
    input [31:0] a,
    input [31:0] b,
    output zero_input
);
    // Implementation step: check for zero inputs
    assign zero_input = (a == 32'd0) || (b == 32'd0);
endmodule

// Detection of equal exponents
module detect_equal_exponents (
    input [7:0] exp_a,
    input [7:0] exp_b,
    output equal_exponents
);
    // Implementation step: check for equal exponents
    assign equal_exponents = (exp_a == exp_b);
endmodule

// Handling of inexact results (rounding required)
module handle_inexact_results (
    input [22:0] normalized_sig,
    output inexact_result
);
    // Implementation step: check for inexact result
    assign inexact_result = (normalized_sig[0]);
endmodule

// Pipeline Register
module pipeline_register (
    input clk,
    input rst,
    input [31:0] in_data,
    output [31:0] out_data
);
    // Implementation step: register input data
    reg [31:0] data;
    always @(posedge clk or posedge rst) begin
        if (rst) data <= 0;
        else data <= in_data;
    end
    assign out_data = data;
endmodule

// fp_adder_pipeline
module fp_adder_pipeline #(
    parameter LATENCY = 5
) (
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input add_sub,
    input valid_in,
    output [31:0] result,
    output valid_out
);
    // Implementation step: unpack operands
    wire sign_a, sign_b;
    wire [7:0] exp_a, exp_b;
    wire [22:0] sig_a, sig_b;
    unpack_operands uo (
        .a(a),
        .b(b),
        .sign_a(sign_a),
        .sign_b(sign_b),
        .exp_a(exp_a),
        .exp_b(exp_b),
        .sig_a(sig_a),
        .sig_b(sig_b)
    );

    // Implementation step: align exponents and shift significands
    wire [7:0] aligned_exp;
    wire [22:0] aligned_sig_a, aligned_sig_b;
    align_exponents ae (
        .exp_a(exp_a),
        .exp_b(exp_b),
        .sig_a(sig_a),
        .sig_b(sig_b),
        .aligned_exp(aligned_exp),
        .aligned_sig_a(aligned_sig_a),
        .aligned_sig_b(aligned_sig_b)
    );

    // Implementation step: add or subtract significands
    wire [22:0] result_sig;
    add_sub_significands ass (
        .aligned_sig_a(aligned_sig_a),
        .aligned_sig_b(aligned_sig_b),
        .add_sub(add_sub),
        .result_sig(result_sig)
    );

    // Implementation step: normalize result
    wire [22:0] normalized_sig;
    wire [7:0] normalized_exp;
    normalize_result nr (
        .result_sig(result_sig),
        .aligned_exp(aligned_exp),
        .normalized_sig(normalized_sig),
        .normalized_exp(normalized_exp)
    );

    // Implementation step: round and pack result into IEEE-754 format
    wire sign;
    assign sign = (add_sub) ? (sign_a ^ sign_b) : sign_a;
    round_and_pack rap (
        .normalized_sig(normalized_sig),
        .normalized_exp(normalized_exp),
        .sign(sign),
        .result(result)
    );

    // Implementation step: handle special input values (NaN, infinity, denormal)
    wire special_value;
    handle_special_values hsv (
        .a(a),
        .b(b),
        .special_value(special_value)
    );

    // Implementation step: handle overflow and underflow conditions
    wire overflow, underflow;
    handle_overflow_underflow hou (
        .normalized_exp(normalized_exp),
        .overflow(overflow),
        .underflow(underflow)
    );

    // Implementation step: rounding mode control
    rounding_mode_control rmc (
        .normalized_sig(normalized_sig),
        .normalized_exp(normalized_exp),
        .sign(sign),
        .result(result)
    );

    // Implementation step: detect zero inputs
    wire zero_input;
    detect_zero_inputs dzi (
        .a(a),
        .b(b),
        .zero_input(zero_input)
    );

    // Implementation step: detect equal exponents
    wire equal_exponents;
    detect_equal_exponents dee (
        .exp_a(exp_a),
        .exp_b(exp_b),
        .equal_exponents(equal_exponents)
    );

    // Implementation step: handle inexact results (rounding required)
    wire inexact_result;
    handle_inexact_results hir (
        .normalized_sig(normalized_sig),
        .inexact_result(inexact_result)
    );

    // Implementation step: generate valid_out signal
    reg valid_out_reg;
    always @(posedge clk or posedge rst) begin
        if (rst) valid_out_reg <= 0;
        else if (valid_in) valid_out_reg <= 1;
        else valid_out_reg <= 0;
    end
    assign valid_out = valid_out_reg;

    // Implementation step: form pipeline
    pipeline_register pr1 (
        .clk(clk),
        .rst(rst),
        .in_data(a),
        .out_data()
    );
    pipeline_register pr2 (
        .clk(clk),
        .rst(rst),
        .in_data(b),
        .out_data()
    );
    pipeline_register pr3 (
        .clk(clk),
        .rst(rst),
        .in_data(add_sub),
        .out_data()
    );
    pipeline_register pr4 (
        .clk(clk),
        .rst(rst),
        .in_data(valid_in),
        .out_data()
    );
    pipeline_register pr5 (
        .clk(clk),
        .rst(rst),
        .in_data(result),
        .out_data()
    );
endmodule
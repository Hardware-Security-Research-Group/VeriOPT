// Define a module for floating-point unpacking
module fp_unpack(
    input [31:0] a,
    output sign,
    output [7:0] exp,
    output [22:0] sig
);
    // Implementation Step 1: Unpack operands (Stage 1)
    assign sign = a[31];
    assign exp = a[30:23];
    assign sig = a[22:0];
endmodule

// Define a module for floating-point packing
module fp_pack(
    input sign,
    input [7:0] exp,
    input [22:0] sig,
    output [31:0] result
);
    // Implementation Step 5: Round and Pack into IEEE-754 Format (Stage 5)
    assign result = {sign, exp, sig};
endmodule

// Define a module for exponent alignment and significand shift
module exp_align(
    input [7:0] exp_a,
    input [7:0] exp_b,
    input [22:0] sig_a,
    input [22:0] sig_b,
    output [7:0] aligned_exp,
    output [22:0] aligned_sig_a,
    output [22:0] aligned_sig_b
);
    // Implementation Step 2: Exponent Alignment and Significand Shift (Stage 2)
    wire [7:0] exp_diff;
    assign exp_diff = exp_a - exp_b;
    assign aligned_exp = exp_a;
    assign aligned_sig_a = sig_a;
    assign aligned_sig_b = (exp_diff > 0)? (sig_b >> exp_diff) : (sig_b << -exp_diff);
endmodule

// Define a module for add/sub significands
module add_sub_sig(
    input [22:0] sig_a,
    input [22:0] sig_b,
    input add_sub,
    output [22:0] result
);
    // Implementation Step 3: Add/Sub Significands (Stage 3)
    wire [22:0] sum;
    assign sum = sig_a + sig_b;
    assign result = (add_sub)? (sig_a - sig_b) : sum;
endmodule

// Define a module for normalization
module normalize(
    input [7:0] exp,
    input [22:0] sig,
    output [7:0] norm_exp,
    output [22:0] norm_sig
);
    // Implementation Step 4: Normalize Result (Stage 4)
    wire [22:0] shifted_sig;
    assign shifted_sig = (sig[22])? (sig << 1) : sig;
    assign norm_exp = (sig[22])? (exp + 1) : exp;
    assign norm_sig = shifted_sig;
endmodule

// Define a module for rounding
module round(
    input [22:0] sig,
    output [22:0] rounded_sig
);
    // Implementation Step 5: Round and Pack into IEEE-754 Format (Stage 5)
    wire [22:0] rounded;
    assign rounded = (sig[22] && (sig[21:0]!= 0))? (sig + 1) : sig;
    assign rounded_sig = rounded;
endmodule

// Define a module for detection logic
module detection(
    input [31:0] a,
    input [31:0] b,
    output zero_input,
    output equal_exponents,
    output overflow,
    output underflow,
    output inexact,
    output nan,
    output inf
);
    // Implementation Step 6: Detection Logic
    wire a_zero, b_zero;
    assign a_zero = (a == 32'd0);
    assign b_zero = (b == 32'd0);
    assign zero_input = a_zero || b_zero;

    wire [7:0] exp_a, exp_b;
    assign exp_a = a[30:23];
    assign exp_b = b[30:23];
    assign equal_exponents = (exp_a == exp_b);

    assign overflow = (exp_a == 8'd255);
    assign underflow = (exp_a == 8'd0);

    assign inexact = (a[22:0]!= 0) || (b[22:0]!= 0);

    assign nan = (a[30:23] == 8'd255) && (a[22:0]!= 0);
    assign inf = (a[30:23] == 8'd255) && (a[22:0] == 0);
endmodule

// Define a module for pipeline control
module pipeline_control(
    input clk,
    input rst,
    input valid_in,
    output valid_out
);
    // Implementation Step 7: Pipeline Control
    // Fix: Use LATENCY parameter to control the number of pipeline stages
    parameter LATENCY = 5;
    reg [LATENCY-1:0] pipeline_reg;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pipeline_reg <= 0;
        end else if (valid_in) begin
            pipeline_reg <= pipeline_reg + 1;
        end
    end
    assign valid_out = (pipeline_reg == LATENCY-1);
endmodule

// Define a module for handling special cases
module special_cases(
    input [31:0] a,
    input [31:0] b,
    input add_sub,
    output [31:0] result
);
    // Implementation Step: Handle special cases
    wire [7:0] exp_a, exp_b;
    assign exp_a = a[30:23];
    assign exp_b = b[30:23];

    wire nan_a, nan_b;
    assign nan_a = (exp_a == 8'd255) && (a[22:0]!= 0);
    assign nan_b = (exp_b == 8'd255) && (b[22:0]!= 0);

    wire inf_a, inf_b;
    assign inf_a = (exp_a == 8'd255) && (a[22:0] == 0);
    assign inf_b = (exp_b == 8'd255) && (b[22:0] == 0);

    assign result = (nan_a || nan_b)? 32'dNaN : (inf_a && inf_b)? (add_sub? 32'd0 : 32'dNaN) : (inf_a)? 32'dInf : (inf_b)? 32'dInf : 32'd0;
endmodule

// Define the top-level module for the pipelined floating-point adder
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
    // Implementation Step 1: Unpack operands (Stage 1)
    wire sign_a, sign_b;
    wire [7:0] exp_a, exp_b;
    wire [22:0] sig_a, sig_b;
    fp_unpack unpack_a(a, sign_a, exp_a, sig_a);
    fp_unpack unpack_b(b, sign_b, exp_b, sig_b);

    // Implementation Step 2: Exponent Alignment and Significand Shift (Stage 2)
    wire [7:0] aligned_exp;
    wire [22:0] aligned_sig_a, aligned_sig_b;
    exp_align align(exp_a, exp_b, sig_a, sig_b, aligned_exp, aligned_sig_a, aligned_sig_b);

    // Implementation Step 3: Add/Sub Significands (Stage 3)
    wire [22:0] sum;
    add_sub_sig add_sub_sig(aligned_sig_a, aligned_sig_b, add_sub, sum);

    // Implementation Step 4: Normalize Result (Stage 4)
    wire [7:0] norm_exp;
    wire [22:0] norm_sig;
    normalize normalize(norm_exp, sum, norm_exp, norm_sig);

    // Implementation Step 5: Round and Pack into IEEE-754 Format (Stage 5)
    wire [22:0] rounded_sig;
    round round(norm_sig, rounded_sig);
    wire [31:0] temp_result;
    fp_pack pack(sign_a, norm_exp, rounded_sig, temp_result);

    // Implementation Step 6: Detection Logic
    wire zero_input, equal_exponents, overflow, underflow, inexact, nan, inf;
    detection detect(a, b, zero_input, equal_exponents, overflow, underflow, inexact, nan, inf);

    // Implementation Step 7: Pipeline Control
    // Fix: Use pipeline_control module with LATENCY parameter
    pipeline_control control(clk, rst, valid_in, valid_out);

    // Fix: Use a temporary signal to hold the result
    reg [31:0] output_result;
    always @(posedge clk) begin
        if (valid_out) begin
            output_result <= temp_result;
        end else begin
            output_result <= 32'd0;
        end
    end
    assign result = output_result;

    // Fix: Replace assign statement with a wire signal
    wire [31:0] output;
    always @(posedge clk) begin
        if (valid_out) begin
            output <= temp_result;
        end else begin
            output <= 32'd0;
        end
    end
    assign result = output;

    // Implementation Step 8: Parameterization
    // Fix: Use LATENCY parameter to control the number of pipeline stages
    // This is already implemented in the pipeline_control module
endmodule
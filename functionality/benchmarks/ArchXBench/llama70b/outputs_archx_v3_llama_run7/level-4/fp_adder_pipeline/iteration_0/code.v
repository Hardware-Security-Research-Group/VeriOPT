// Define a module to unpack operands
module unpack_operands(
    input [31:0] a,
    input [31:0] b,
    output sign_a,
    output [7:0] exp_a,
    output [22:0] sig_a,
    output sign_b,
    output [7:0] exp_b,
    output [22:0] sig_b
);
    // Step 1: Unpack operands (Stage 1)
    // Extract sign bits
    assign sign_a = a[31];
    assign sign_b = b[31];
    
    // Extract exponent bits
    assign exp_a = a[30:23];
    assign exp_b = b[30:23];
    
    // Extract significand bits
    assign sig_a = a[22:0];
    assign sig_b = b[22:0];
endmodule

// Define a module to align exponents and shift significands
module exponent_align(
    input [7:0] exp_a,
    input [7:0] exp_b,
    input [22:0] sig_a,
    input [22:0] sig_b,
    output [7:0] aligned_exp,
    output [22:0] aligned_sig_a,
    output [22:0] aligned_sig_b
);
    // Step 2: Exponent alignment and significand shift (Stage 2)
    // Determine the maximum exponent
    wire [7:0] max_exp;
    assign max_exp = (exp_a > exp_b) ? exp_a : exp_b;
    
    // Align exponents and shift significands
    assign aligned_exp = max_exp;
    assign aligned_sig_a = (exp_a == max_exp) ? sig_a : sig_a >> (max_exp - exp_a);
    assign aligned_sig_b = (exp_b == max_exp) ? sig_b : sig_b >> (max_exp - exp_b);
endmodule

// Define a module to add/sub significands
module significand_add_sub(
    input [22:0] aligned_sig_a,
    input [22:0] aligned_sig_b,
    input add_sub,
    output [22:0] result_sig
);
    // Step 3: Add/sub significands (Stage 3)
    // Perform addition or subtraction based on control signal
    assign result_sig = (add_sub) ? aligned_sig_a - aligned_sig_b : aligned_sig_a + aligned_sig_b;
endmodule

// Define a module to normalize the result
module normalize_result(
    input [7:0] aligned_exp,
    input [22:0] result_sig,
    output [7:0] normalized_exp,
    output [22:0] normalized_sig
);
    // Step 4: Normalize result (Stage 4)
    // Check for leading zeros in the significand
    wire [4:0] leading_zeros;
    assign leading_zeros = $clog2(result_sig[22:1]) + 1;
    
    // Normalize the exponent and significand
    assign normalized_exp = aligned_exp - leading_zeros;
    assign normalized_sig = result_sig >> leading_zeros;
endmodule

// Define a module to round and pack the result
module round_and_pack(
    input [7:0] normalized_exp,
    input [22:0] normalized_sig,
    output [31:0] result
);
    // Step 5: Round and pack result (Stage 5)
    // Round the significand to the nearest even value
    wire [22:0] rounded_sig;
    assign rounded_sig = (normalized_sig[0]) ? normalized_sig + 1 : normalized_sig;
    
    // Pack the result into IEEE-754 format
    assign result = {normalized_exp, rounded_sig};
endmodule

// Define the top-level module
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
    // Step 1: Unpack operands (Stage 1)
    wire sign_a, sign_b;
    wire [7:0] exp_a, exp_b;
    wire [22:0] sig_a, sig_b;
    unpack_operands unpack_ops(
        .a(a),
        .b(b),
        .sign_a(sign_a),
        .exp_a(exp_a),
        .sig_a(sig_a),
        .sign_b(sign_b),
        .exp_b(exp_b),
        .sig_b(sig_b)
    );
    
    // Step 2: Exponent alignment and significand shift (Stage 2)
    wire [7:0] aligned_exp;
    wire [22:0] aligned_sig_a, aligned_sig_b;
    exponent_align exp_align(
        .exp_a(exp_a),
        .exp_b(exp_b),
        .sig_a(sig_a),
        .sig_b(sig_b),
        .aligned_exp(aligned_exp),
        .aligned_sig_a(aligned_sig_a),
        .aligned_sig_b(aligned_sig_b)
    );
    
    // Step 3: Add/sub significands (Stage 3)
    wire [22:0] result_sig;
    significand_add_sub sig_add_sub(
        .aligned_sig_a(aligned_sig_a),
        .aligned_sig_b(aligned_sig_b),
        .add_sub(add_sub),
        .result_sig(result_sig)
    );
    
    // Step 4: Normalize result (Stage 4)
    wire [7:0] normalized_exp;
    wire [22:0] normalized_sig;
    normalize_result norm_result(
        .aligned_exp(aligned_exp),
        .result_sig(result_sig),
        .normalized_exp(normalized_exp),
        .normalized_sig(normalized_sig)
    );
    
    // Step 5: Round and pack result (Stage 5)
    wire [31:0] packed_result;
    round_and_pack round_pack(
        .normalized_exp(normalized_exp),
        .normalized_sig(normalized_sig),
        .result(packed_result)
    );
    
    // Pipeline registers
    reg [31:0] pipeline_reg [LATENCY-1:0];
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            for (int i = 0; i < LATENCY; i++) begin
                pipeline_reg[i] <= 0;
            end
        end else begin
            pipeline_reg[0] <= packed_result;
            for (int i = 1; i < LATENCY; i++) begin
                pipeline_reg[i] <= pipeline_reg[i-1];
            end
        end
    end
    
    // Output result and valid signal
    assign result = pipeline_reg[LATENCY-1];
    assign valid_out = (pipeline_reg[LATENCY-1] != 0);
endmodule
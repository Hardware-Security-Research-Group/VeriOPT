// Helper module to unpack operands
module fp_unpack(
    input [31:0] a,
    output sign_a,
    output [7:0] exp_a,
    output [22:0] sig_a
);
    assign sign_a = a[31];
    assign exp_a = a[30:23];
    assign sig_a = a[22:0];
endmodule

// Helper module to align exponents and shift significands
module fp_align(
    input [7:0] exp_a,
    input [7:0] exp_b,
    input [22:0] sig_a,
    input [22:0] sig_b,
    output [7:0] aligned_exp,
    output [22:0] aligned_sig_a,
    output [22:0] aligned_sig_b
);
    wire [7:0] max_exp;
    assign max_exp = (exp_a > exp_b) ? exp_a : exp_b;
    assign aligned_exp = max_exp;
    assign aligned_sig_a = (exp_a == max_exp) ? sig_a : sig_a << (max_exp - exp_a);
    assign aligned_sig_b = (exp_b == max_exp) ? sig_b : sig_b << (max_exp - exp_b);
endmodule

// Helper module to add/sub significands
module fp_add_sub(
    input [22:0] sig_a,
    input [22:0] sig_b,
    input add_sub,
    output [22:0] result
);
    assign result = (add_sub) ? sig_a - sig_b : sig_a + sig_b;
endmodule

// Helper module to normalize result
module fp_normalize(
    input [7:0] exp,
    input [22:0] sig,
    output [7:0] normalized_exp,
    output [22:0] normalized_sig
);
    wire [7:0] new_exp;
    assign new_exp = (sig[22]) ? exp + 1 : exp;
    assign normalized_exp = new_exp;
    assign normalized_sig = (sig[22]) ? sig >> 1 : sig;
endmodule

// Helper module to round and pack result
module fp_round_pack(
    input [7:0] exp,
    input [22:0] sig,
    output [31:0] result
);
    wire [31:0] packed_result;
    assign packed_result = {exp, sig};
    assign result = packed_result;
endmodule

// Helper module to handle special cases
module fp_handle_special_cases(
    input [31:0] a,
    input [31:0] b,
    output [31:0] result
);
    // Handle zero inputs
    if (a == 32'b0 || b == 32'b0) begin
        assign result = 32'b0;
    end else if (a[31:23] == 8'b11111111 || b[31:23] == 8'b11111111) begin
        // Handle NaN and INF propagation
        assign result = (a[31:23] == 8'b11111111) ? a : b;
    end else begin
        assign result = a + b;
    end
endmodule

// Main module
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

    // Step 1: Unpack operands
    reg sign_a, sign_b;
    reg [7:0] exp_a, exp_b;
    reg [22:0] sig_a, sig_b;
    fp_unpack u_a(a, sign_a, exp_a, sig_a);
    fp_unpack u_b(b, sign_b, exp_b, sig_b);

    // Step 2: Align exponents and shift significands
    reg [7:0] aligned_exp;
    reg [22:0] aligned_sig_a, aligned_sig_b;
    fp_align u_align(exp_a, exp_b, sig_a, sig_b, aligned_exp, aligned_sig_a, aligned_sig_b);

    // Step 3: Add/sub significands
    reg [22:0] add_sub_result;
    fp_add_sub u_add_sub(aligned_sig_a, aligned_sig_b, add_sub, add_sub_result);

    // Step 4: Normalize result
    reg [7:0] normalized_exp;
    reg [22:0] normalized_sig;
    fp_normalize u_normalize(aligned_exp, add_sub_result, normalized_exp, normalized_sig);

    // Step 5: Round and pack result
    reg [31:0] rounded_packed_result;
    fp_round_pack u_round_pack(normalized_exp, normalized_sig, rounded_packed_result);

    // Step 6: Handle special cases
    reg [31:0] special_case_result;
    fp_handle_special_cases u_special_case(a, b, special_case_result);

    // Step 7: Implement pipeline registers
    reg [31:0] pipeline_regs[LATENCY-1:0];
    always @(posedge clk or negedge rst) begin
        if (~rst) begin
            for (int i = 0; i < LATENCY-1; i++) begin
                pipeline_regs[i] <= 32'b0;
            end
        end else begin
            for (int i = 0; i < LATENCY-2; i++) begin
                pipeline_regs[i] <= pipeline_regs[i+1];
            end
            pipeline_regs[LATENCY-2] <= rounded_packed_result;
        end
    end

    // Step 8: Implement control logic
    reg valid_out_reg;
    always @(posedge clk or negedge rst) begin
        if (~rst) begin
            valid_out_reg <= 1'b0;
        end else begin
            valid_out_reg <= valid_in;
        end
    end

    // Output assignments
    assign result = pipeline_regs[LATENCY-2];
    assign valid_out = valid_out_reg;

    // Step 9: Parameterize pipeline depth
    // Already parameterized in the module declaration

    // Step 10: Test and verify
    // Not implemented in this code block, but will be implemented in the testbench

endmodule
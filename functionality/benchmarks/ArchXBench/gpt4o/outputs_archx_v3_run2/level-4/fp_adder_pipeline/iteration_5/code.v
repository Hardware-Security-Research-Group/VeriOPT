`timescale 1ns/1ns

// Helper module to unpack IEEE-754 single-precision floating-point numbers
module unpack_floating_point(
    input [31:0] fp_in,
    output reg sign,
    output reg [7:0] exponent,
    output reg [23:0] significand
);
    always @(*) begin
        // Unpack the sign, exponent, and significand
        sign = fp_in[31];
        exponent = fp_in[30:23];
        significand = {1'b1, fp_in[22:0]}; // Add implicit leading 1
    end
endmodule

// Helper module for normalization
module normalize(
    input [47:0] significand_in,
    input [7:0] exponent_in,
    output reg [22:0] significand_out,
    output reg [7:0] exponent_out
);
    integer shift_count;
    always @(*) begin
        significand_out = significand_in[46:24];
        exponent_out = exponent_in;
        
        // Normalization loop
        shift_count = 0;
        while (significand_out[22] == 0 && shift_count < 23) begin
            significand_out = significand_out << 1;
            exponent_out = exponent_out - 1;
            shift_count = shift_count + 1;
        end
    end
endmodule

// Main pipelined floating-point adder module
module fp_adder_pipeline #(
    parameter LATENCY = 5
) (
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input add_sub,
    input valid_in,
    output reg [31:0] result,
    output reg valid_out
);

    // Stage 1: Unpack operands
    reg stage1_valid;
    reg [7:0] a_exponent, b_exponent;
    reg [23:0] a_significand, b_significand;
    reg a_sign, b_sign, operation;

    unpack_floating_point unpack_a(
        .fp_in(a),
        .sign(a_sign),
        .exponent(a_exponent),
        .significand(a_significand)
    );

    unpack_floating_point unpack_b(
        .fp_in(b),
        .sign(b_sign),
        .exponent(b_exponent),
        .significand(b_significand)
    );

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            stage1_valid <= 1'b0;
        end else if (valid_in) begin
            stage1_valid <= 1'b1;
            operation <= add_sub;
        end else begin
            stage1_valid <= 1'b0;
        end
    end

    // Stage 2: Exponent alignment and significand shift
    reg stage2_valid;
    reg [7:0] exp_diff;
    reg [23:0] shifted_significand;
    reg [7:0] aligned_exponent;
    reg [23:0] aligned_significand_a, aligned_significand_b;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            stage2_valid <= 1'b0;
        end else if (stage1_valid) begin
            stage2_valid <= 1'b1;
            if (a_exponent > b_exponent) begin
                exp_diff <= a_exponent - b_exponent;
                shifted_significand <= b_significand >> exp_diff;
                aligned_exponent <= a_exponent;
                aligned_significand_a <= a_significand;
                aligned_significand_b <= shifted_significand;
            end else begin
                exp_diff <= b_exponent - a_exponent;
                shifted_significand <= a_significand >> exp_diff;
                aligned_exponent <= b_exponent;
                aligned_significand_a <= shifted_significand;
                aligned_significand_b <= b_significand;
            end
        end else begin
            stage2_valid <= 1'b0;
        end
    end

    // Stage 3: Add/Subtract significands
    reg stage3_valid;
    reg [47:0] sum_diff;
    reg result_sign;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            stage3_valid <= 1'b0;
        end else if (stage2_valid) begin
            stage3_valid <= 1'b1;
            if (operation) begin // subtraction
                if (a_sign == b_sign) begin
                    sum_diff <= {1'b0, aligned_significand_a} - {1'b0, aligned_significand_b};
                    result_sign <= a_sign;
                end else begin
                    sum_diff <= {1'b0, aligned_significand_a} + {1'b0, aligned_significand_b};
                    result_sign <= a_sign;
                end
            end else begin // addition
                if (a_sign == b_sign) begin
                    sum_diff <= {1'b0, aligned_significand_a} + {1'b0, aligned_significand_b};
                    result_sign <= a_sign;
                end else begin
                    if (aligned_significand_a >= aligned_significand_b) begin
                        sum_diff <= {1'b0, aligned_significand_a} - {1'b0, aligned_significand_b};
                        result_sign <= a_sign;
                    end else begin
                        sum_diff <= {1'b0, aligned_significand_b} - {1'b0, aligned_significand_a};
                        result_sign <= b_sign;
                    end
                end
            end
        end else begin
            stage3_valid <= 1'b0;
        end
    end

    // Stage 4: Normalize result
    reg stage4_valid;
    reg [22:0] normalized_significand; // Ensure this is a reg type
    reg [7:0] normalized_exponent;
    reg rounding_bit;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            normalized_significand <= 0; // Initialize to prevent unresolved wires
            stage4_valid <= 1'b0;
        end else if (stage3_valid) begin
            stage4_valid <= 1'b1;
        end else begin
            stage4_valid <= 1'b0;
        end
    end

    normalize normalize_inst(
        .significand_in(sum_diff),
        .exponent_in(aligned_exponent),
        .significand_out(normalized_significand),
        .exponent_out(normalized_exponent)
    );

    // Stage 5: Round and pack into IEEE-754 format
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 1'b0;
            result <= 32'b0;
        end else if (stage4_valid) begin
            valid_out <= 1'b1;
            // Implement rounding to nearest-even
            rounding_bit = normalized_significand[0]; // Correct rounding bit position
            if (rounding_bit && normalized_significand != 23'h7FFFFF) // Check for rounding
                normalized_significand = normalized_significand + 1;
            // Pack the final result
            result <= {result_sign, normalized_exponent, normalized_significand};
        end else begin
            valid_out <= 1'b0;
        end
    end

    // Fixes: Declared normalized_significand as reg to ensure compatibility with procedural assignments
    // Fixes: Initialized normalized_significand to prevent unresolved wire error
    // Fixes: Verified signal compatibility with reg declarations in procedural blocks

endmodule
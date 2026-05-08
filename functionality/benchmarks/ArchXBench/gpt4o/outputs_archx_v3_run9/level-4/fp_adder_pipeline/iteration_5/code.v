// Helper module: Leading Zero Detector
module leading_zero_detector(
    input [23:0] mantissa,
    output reg [4:0] shift_count
);
    integer i;
    always @(*) begin
        shift_count = 24; // Maximum shift
        for (i = 23; i >= 0; i = i - 1) begin
            if (mantissa[i] == 1'b1) begin
                shift_count = 23 - i;
                break;
            end
        end
    end
endmodule

// Main pipelined floating-point adder module
module fp_adder_pipeline #(
    parameter LATENCY = 5
)(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input add_sub,
    input valid_in,
    output reg [31:0] result,
    output reg valid_out
);

    // Stage 1: Unpack operands and handle special cases
    reg [31:0] a_reg, b_reg;
    reg add_sub_reg;
    reg valid_stage1, valid_stage2, valid_stage3, valid_stage4, valid_stage5; // Valid signal pipeline
    reg a_sign, b_sign;
    reg [7:0] a_exp, b_exp;
    reg [23:0] a_mant, b_mant;
    reg special_case_detected;
    reg [31:0] special_case_result;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            a_reg <= 32'b0;
            b_reg <= 32'b0;
            add_sub_reg <= 1'b0;
            valid_stage1 <= 1'b0; // Initialize valid signal
        end else if (valid_in) begin
            a_reg <= a;
            b_reg <= b;
            add_sub_reg <= add_sub;
            valid_stage1 <= valid_in; // Pass valid signal to stage 1
        end
    end
    
    always @(*) begin
        // Unpack operands
        a_sign = a_reg[31];
        b_sign = b_reg[31];
        a_exp = a_reg[30:23];
        b_exp = b_reg[30:23];
        a_mant = {1'b1, a_reg[22:0]}; // Implicit leading 1
        b_mant = {1'b1, b_reg[22:0]}; // Implicit leading 1

        // Handle special cases: NaN, infinity, zero
        special_case_detected = 1'b0;
        special_case_result = 32'b0;
        if (a_exp == 8'hFF || b_exp == 8'hFF) begin
            // Handle NaNs and infinities
            special_case_detected = 1'b1;
            if (a_exp == 8'hFF && a_mant != 0)
                special_case_result = a_reg; // NaN
            else if (b_exp == 8'hFF && b_mant != 0)
                special_case_result = b_reg; // NaN
            else if (a_exp == 8'hFF)
                special_case_result = a_reg; // Infinity
            else if (b_exp == 8'hFF)
                special_case_result = b_reg; // Infinity
        end else if (a_exp == 8'h00 && a_mant == 0) begin
            // Handle zero
            special_case_detected = 1'b1;
            special_case_result = b_reg ^ {add_sub_reg, 31'b0}; // Consider subtraction
        end else if (b_exp == 8'h00 && b_mant == 0) begin
            // Handle zero
            special_case_detected = 1'b1;
            special_case_result = a_reg;
        end
    end

    // Stage 2: Exponent alignment and significand shift
    reg [7:0] exp_diff;
    reg [23:0] a_mant_shifted, b_mant_shifted;
    reg a_larger;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_stage2 <= 1'b0; // Initialize valid signal
        end else begin
            valid_stage2 <= valid_stage1; // Pass valid signal to stage 2
            if (!special_case_detected) begin
                if (a_exp > b_exp) begin
                    exp_diff = a_exp - b_exp;
                    a_mant_shifted = a_mant;
                    b_mant_shifted = b_mant >> exp_diff;
                    a_larger = 1'b1;
                end else begin
                    exp_diff = b_exp - a_exp;
                    a_mant_shifted = a_mant >> exp_diff;
                    b_mant_shifted = b_mant;
                    a_larger = 1'b0;
                end
            end
        end
    end

    // Stage 3: Add/Subtract significands
    reg [24:0] sum;
    reg [7:0] result_exp;
    reg result_sign;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_stage3 <= 1'b0; // Initialize valid signal
        end else begin
            valid_stage3 <= valid_stage2; // Pass valid signal to stage 3
            if (!special_case_detected) begin
                if (add_sub_reg == 1'b0) begin // Addition
                    sum = a_mant_shifted + b_mant_shifted;
                    result_sign = a_larger ? a_sign : b_sign;
                end else begin // Subtraction
                    if (a_mant_shifted >= b_mant_shifted) begin
                        sum = a_mant_shifted - b_mant_shifted;
                        result_sign = a_sign;
                    end else begin
                        sum = b_mant_shifted - a_mant_shifted;
                        result_sign = b_sign;
                    end
                end
                result_exp = a_larger ? a_exp : b_exp;
            end
        end
    end

    // Stage 4: Normalize result
    wire [4:0] shift_count;
    leading_zero_detector lz_det(.mantissa(sum[23:0]), .shift_count(shift_count));
    reg [23:0] normalized_mantissa;
    reg [7:0] normalized_exp;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_stage4 <= 1'b0; // Initialize valid signal
        end else begin
            valid_stage4 <= valid_stage3; // Pass valid signal to stage 4
            if (!special_case_detected) begin
                normalized_mantissa = sum[23:0] << shift_count;
                normalized_exp = result_exp - shift_count;
            end
        end
    end

    // Stage 5: Round and pack result
    reg [31:0] final_result;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_stage5 <= 1'b0; // Initialize valid signal
            final_result <= 32'b0;
        end else begin
            valid_stage5 <= valid_stage4; // Pass valid signal to stage 5
            if (special_case_detected) begin
                final_result <= special_case_result; // Output special case result
            end else begin
                final_result <= {result_sign, normalized_exp, normalized_mantissa[22:0]};
            end
        end
    end
    
    // Output assignments
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result <= 32'b0;
            valid_out <= 1'b0;
        end else begin
            result <= final_result;
            valid_out <= valid_stage5; // Output final valid signal
        end
    end

    // Enhanced debugging statements for tracking pipeline progression
    always @(posedge clk) begin
        if (~rst) begin
            $display("Stage 1 Valid: %b, a_exp: %d, b_exp: %d, Special Case: %b", valid_stage1, a_exp, b_exp, special_case_detected);
            $display("Stage 2 Valid: %b, exp_diff: %d", valid_stage2, exp_diff);
            $display("Stage 3 Valid: %b, sum: %d", valid_stage3, sum);
            $display("Stage 4 Valid: %b, norm_exp: %d, shift_count: %d", valid_stage4, normalized_exp, shift_count);
            $display("Stage 5 Valid: %b, final_result: %h", valid_stage5, final_result);
        end
    end

endmodule
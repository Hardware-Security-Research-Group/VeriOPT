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

    // IEEE-754 Single-Precision format breakdown
    localparam SIGN_BITS = 1;
    localparam EXP_BITS = 8;
    localparam SIG_BITS = 23;
    localparam BIAS = 127;

    // Stage 1: Unpack Operands
    reg [SIGN_BITS-1:0] sign_a, sign_b;
    reg [EXP_BITS-1:0] exp_a, exp_b;
    reg [SIG_BITS:0] sig_a, sig_b;  // Include implicit leading 1

    // Special case flags
    reg is_zero_a, is_zero_b, is_inf_a, is_inf_b, is_nan_a, is_nan_b;

    // Stage 2: Exponent Alignment and Significand Shift
    reg [EXP_BITS-1:0] exp_diff;
    reg [SIG_BITS:0] aligned_sig_a, aligned_sig_b;

    // Stage 3: Perform Addition/Subtraction
    reg [SIG_BITS+1:0] sum_diff;  // Extra bit for carry/borrow

    // Stage 4: Normalize the Result
    reg [SIG_BITS:0] normalized_sig;
    reg [EXP_BITS-1:0] normalized_exp;

    // Stage 5: Round and Pack the Result
    reg [SIGN_BITS-1:0] result_sign;
    reg [EXP_BITS-1:0] result_exp;
    reg [SIG_BITS-1:0] result_sig;

    // Pipeline registers
    reg [31:0] pipeline_reg [0:LATENCY-1];
    reg valid_pipeline [0:LATENCY-1];

    // Stage 1: Unpack operands and check special cases
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all signals
            sign_a <= 0;
            sign_b <= 0;
            exp_a <= 0;
            exp_b <= 0;
            sig_a <= 0;
            sig_b <= 0;
            is_zero_a <= 0;
            is_zero_b <= 0;
            is_inf_a <= 0;
            is_inf_b <= 0;
            is_nan_a <= 0;
            is_nan_b <= 0;
            valid_pipeline[0] <= 0;
        end else if (valid_in) begin
            // Unpack operands
            sign_a <= a[31];
            sign_b <= b[31];
            exp_a <= a[30:23];
            exp_b <= b[30:23];
            sig_a <= (a[30:23] == 0) ? {1'b0, a[22:0]} : {1'b1, a[22:0]};  // Handle denormals
            sig_b <= (b[30:23] == 0) ? {1'b0, b[22:0]} : {1'b1, b[22:0]};  // Handle denormals
            // Detect special cases
            is_zero_a <= (a[30:0] == 0);
            is_zero_b <= (b[30:0] == 0);
            is_inf_a <= (exp_a == 8'hFF) && (a[22:0] == 0);
            is_inf_b <= (exp_b == 8'hFF) && (b[22:0] == 0);
            is_nan_a <= (exp_a == 8'hFF) && (a[22:0] != 0);
            is_nan_b <= (exp_b == 8'hFF) && (b[22:0] != 0);
            valid_pipeline[0] <= 1;
        end
    end

    // Stage 2: Exponent Alignment and Significand Shift
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            exp_diff <= 0;
            aligned_sig_a <= 0;
            aligned_sig_b <= 0;
            valid_pipeline[1] <= 0;
        end else if (valid_pipeline[0]) begin
            // Align exponents
            if (exp_a > exp_b) begin
                exp_diff <= exp_a - exp_b;
                aligned_sig_a <= sig_a;
                aligned_sig_b <= sig_b >> exp_diff;
            end else begin
                exp_diff <= exp_b - exp_a;
                aligned_sig_a <= sig_a >> exp_diff;
                aligned_sig_b <= sig_b;
            end
            valid_pipeline[1] <= 1;
        end
    end

    // Stage 3: Perform Addition/Subtraction
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum_diff <= 0;
            valid_pipeline[2] <= 0;
        end else if (valid_pipeline[1]) begin
            // Perform addition or subtraction
            if (sign_a == sign_b) begin
                sum_diff <= aligned_sig_a + aligned_sig_b;
                result_sign <= sign_a;
            end else begin
                if (aligned_sig_a >= aligned_sig_b) begin
                    sum_diff <= aligned_sig_a - aligned_sig_b;
                    result_sign <= sign_a;
                end else begin
                    sum_diff <= aligned_sig_b - aligned_sig_a;
                    result_sign <= sign_b;
                end
            end
            valid_pipeline[2] <= 1;
        end
    end

    // Stage 4: Normalize the Result
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            normalized_sig <= 0;
            normalized_exp <= 0;
            valid_pipeline[3] <= 0;
        end else if (valid_pipeline[2]) begin
            // Normalize the result
            if (sum_diff[SIG_BITS+1]) begin
                normalized_sig <= sum_diff >> 1;
                normalized_exp <= exp_a + 1;  // Assuming exp_a is the larger
            end else begin
                normalized_sig <= sum_diff;
                normalized_exp <= exp_a;  // Assuming exp_a is the larger
            end
            valid_pipeline[3] <= 1;
        end
    end

    // Stage 5: Round and Pack the Result
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result <= 0;
            valid_out <= 0;
        end else if (valid_pipeline[3]) begin
            // Simplified rounding to nearest (to be improved for full compliance)
            if (normalized_sig[0]) begin
                normalized_sig = normalized_sig + 1;
            end
            result_exp <= normalized_exp;
            result_sig <= normalized_sig[SIG_BITS:1];  // Drop least significant bit
            result <= {result_sign, result_exp, result_sig};
            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end

    // Handle special cases and propagate results
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;
        end else if (valid_pipeline[0]) begin
            if (is_nan_a || is_nan_b) begin
                result <= {1'b0, 8'hFF, 23'h400000}; // NaN representation
                valid_out <= 1;
            end else if (is_inf_a || is_inf_b) begin
                result <= {sign_a ^ sign_b, 8'hFF, 23'h0}; // Infinity representation
                valid_out <= 1;
            end else if (is_zero_a && is_zero_b) begin
                result <= {sign_a & sign_b, 8'h00, 23'h0}; // Zero representation
                valid_out <= 1;
            end
        end
    end

endmodule
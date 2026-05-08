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

    // Stage 1: Operand Unpacking
    reg sign_a, sign_b;
    reg [7:0] exp_a, exp_b;
    reg [23:0] sig_a, sig_b;
    reg is_nan_a, is_nan_b, is_inf_a, is_inf_b, is_zero_a, is_zero_b;

    // Stage 2: Exponent Alignment and Significand Shift
    reg [7:0] aligned_exp;
    reg [23:0] shifted_sig_a, shifted_sig_b;

    // Stage 3: Add/Subtract Significands
    reg [24:0] result_sig; // One extra bit for carry/borrow
    reg result_sign;

    // Stage 4: Normalize Result
    reg [7:0] normalized_exp;
    reg [23:0] normalized_sig;

    // Stage 5: Rounding and Packing
    reg [31:0] final_result;
    reg overflow_flag, underflow_flag;

    // Pipeline registers for each stage
    reg [LATENCY-1:0] valid_pipeline;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_pipeline <= 0;
            valid_out <= 0;
            result <= 0;
        end else begin
            // Shift valid pipeline and set valid_out
            valid_pipeline <= {valid_pipeline[LATENCY-2:0], valid_in};
            valid_out <= valid_pipeline[LATENCY-1];

            // Stage 1: Unpack Operands
            sign_a <= a[31];
            exp_a <= a[30:23];
            sig_a <= {1'b1, a[22:0]}; // Implicit leading 1 for normalized numbers
            is_nan_a <= (&exp_a) && (|a[22:0]);
            is_inf_a <= (&exp_a) && (~|a[22:0]);
            is_zero_a <= ~|exp_a && ~|a[22:0];

            sign_b <= b[31];
            exp_b <= b[30:23];
            sig_b <= {1'b1, b[22:0]}; // Implicit leading 1 for normalized numbers
            is_nan_b <= (&exp_b) && (|b[22:0]);
            is_inf_b <= (&exp_b) && (~|b[22:0]);
            is_zero_b <= ~|exp_b && ~|b[22:0];

            // Stage 2: Exponent Alignment and Significand Shift
            if (exp_a > exp_b) begin
                aligned_exp <= exp_a;
                shifted_sig_b <= sig_b >> (exp_a - exp_b);
                shifted_sig_a <= sig_a;
            end else begin
                aligned_exp <= exp_b;
                shifted_sig_a <= sig_a >> (exp_b - exp_a);
                shifted_sig_b <= sig_b;
            end

            // Stage 3: Add/Subtract Significands
            if (add_sub ^ sign_a ^ sign_b) begin
                // Subtraction
                if (shifted_sig_a >= shifted_sig_b) begin
                    result_sig <= shifted_sig_a - shifted_sig_b;
                    result_sign <= sign_a;
                end else begin
                    result_sig <= shifted_sig_b - shifted_sig_a;
                    result_sign <= sign_b;
                end
            end else begin
                // Addition
                result_sig <= shifted_sig_a + shifted_sig_b;
                result_sign <= sign_a;
            end

            // Stage 4: Normalize Result
            // Fix: Use leading zero count to adjust for normalization
            integer i;
            if (result_sig[24]) begin
                normalized_sig <= result_sig[24:1];
                normalized_exp <= aligned_exp + 1;
            end else begin
                normalized_sig <= result_sig[23:0];
                normalized_exp <= aligned_exp;
                // Handle normalization for leading zeros
                for (i = 23; i >= 0; i = i - 1) begin
                    if (normalized_sig[i]) begin
                        normalized_sig <= normalized_sig << (23 - i);
                        normalized_exp <= normalized_exp - (23 - i);
                        break; // Ensure proper loop termination
                    end
                end
            end

            // Handle overflow/underflow
            overflow_flag <= (normalized_exp >= 8'hFF);
            underflow_flag <= (normalized_exp == 0);

            // Stage 5: Rounding and Packing
            // Fix: Implement round-to-nearest-even
            if (normalized_sig[0]) begin // Consider sticky bits for correct rounding
                if (normalized_sig[1] || (normalized_sig[2:0] == 3'b100)) begin
                    normalized_sig <= normalized_sig + 1;
                end
            end

            final_result <= {result_sign, normalized_exp, normalized_sig[22:0]};

            // Handle special cases
            if (is_nan_a || is_nan_b) begin
                final_result <= {1'b1, 8'hFF, 23'b1}; // NaN
            end else if (is_inf_a || is_inf_b) begin
                final_result <= {result_sign, 8'hFF, 23'b0}; // Infinity
            end else if (is_zero_a && is_zero_b) begin
                final_result <= 32'b0; // Zero
            end else if (overflow_flag) begin
                final_result <= {result_sign, 8'hFF, 23'b0}; // Overflow to Infinity
            end else if (underflow_flag) begin
                final_result <= 32'b0; // Underflow to Zero
            end

            // Fix: Handle signed zero (0.0 should be positive zero)
            if (result_sig == 0) begin
                final_result <= 32'b0;
            end

            result <= final_result;
        end
    end

endmodule
`timescale 1ns / 1ps

// Floating Point Adder Module
module floating_point_adder #(
    parameter EXP_WIDTH = 8,    // Exponent width
    parameter MANT_WIDTH = 23,  // Mantissa width
    parameter WIDTH = 1 + EXP_WIDTH + MANT_WIDTH, // Total width
    parameter BIAS = (1 << (EXP_WIDTH - 1)) - 1  // Bias for exponent
)(
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode, // Controls rounding mode
    output reg [WIDTH-1:0] sum,
    output reg [2:0] exception_flags
);

    // Step 1: Input Parsing and Initialization
    reg sign_a, sign_b;
    reg [EXP_WIDTH-1:0] exp_a, exp_b;
    reg [MANT_WIDTH:0] mant_a, mant_b; // Include implicit leading one

    // Step 2: Special Case Handling
    wire a_is_zero = (exp_a == 0 && mant_a == 0);
    wire b_is_zero = (exp_b == 0 && mant_b == 0);
    wire a_is_nan = (exp_a == {EXP_WIDTH{1'b1}} && mant_a != 0);
    wire b_is_nan = (exp_b == {EXP_WIDTH{1'b1}} && mant_b != 0);
    wire a_is_inf = (exp_a == {EXP_WIDTH{1'b1}} && mant_a == 0);
    wire b_is_inf = (exp_b == {EXP_WIDTH{1'b1}} && mant_b == 0);

    // Step 3: Exponent Alignment
    reg [EXP_WIDTH-1:0] exp_diff;
    reg [MANT_WIDTH:0] aligned_mant_a, aligned_mant_b;

    // Step 4: Mantissa Addition
    reg [MANT_WIDTH+1:0] sum_mant; // Include carry bit
    reg result_sign;

    // Step 5: Normalization
    reg [MANT_WIDTH:0] normalized_mant;
    reg [EXP_WIDTH-1:0] sum_exp;

    // Step 6: Rounding
    reg [MANT_WIDTH:0] rounded_mant;
    reg [EXP_WIDTH-1:0] rounded_exp;

    // Internal process for floating point addition
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset outputs
            sum <= 0;
            exception_flags <= 0;
        end else begin
            // Parse inputs
            sign_a = a[WIDTH-1];
            sign_b = b[WIDTH-1];
            exp_a = a[WIDTH-2:MANT_WIDTH];
            exp_b = b[WIDTH-2:MANT_WIDTH];
            mant_a = {1'b1, a[MANT_WIDTH-1:0]}; // Implicit leading one
            mant_b = {1'b1, b[MANT_WIDTH-1:0]}; // Implicit leading one

            // Special Case Handling
            if (a_is_nan || b_is_nan) begin
                // NaN Handling
                sum <= {1'b0, {EXP_WIDTH{1'b1}}, 1'b1, {MANT_WIDTH-1{1'b0}}}; // NaN representation
                exception_flags <= 3'b100; // NaN flag
            end else if (a_is_inf && b_is_inf && (sign_a != sign_b)) begin
                // Infinity Handling: Inf - Inf = NaN
                sum <= {1'b0, {EXP_WIDTH{1'b1}}, 1'b1, {MANT_WIDTH-1{1'b0}}}; // NaN representation
                exception_flags <= 3'b100; // NaN flag
            end else if (a_is_inf || b_is_inf) begin
                // Infinity Handling: Inf + any = Inf
                sum <= {sign_a, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}};
                exception_flags <= 3'b000;
            end else if (a_is_zero && b_is_zero) begin
                // Zero Handling
                sum <= {sign_a & sign_b, {EXP_WIDTH{1'b0}}, {MANT_WIDTH{1'b0}}};
                exception_flags <= 3'b000;
            end else begin
                // Exponent Alignment
                if (exp_a > exp_b) begin
                    exp_diff = exp_a - exp_b;
                    aligned_mant_a = mant_a;
                    aligned_mant_b = mant_b >> exp_diff;
                    sum_exp = exp_a;
                end else begin
                    exp_diff = exp_b - exp_a;
                    aligned_mant_a = mant_a >> exp_diff;
                    aligned_mant_b = mant_b;
                    sum_exp = exp_b;
                end

                // Mantissa Addition
                if (sign_a == sign_b) begin
                    sum_mant = aligned_mant_a + aligned_mant_b;
                    result_sign = sign_a;
                end else begin
                    if (aligned_mant_a >= aligned_mant_b) begin
                        sum_mant = aligned_mant_a - aligned_mant_b;
                        result_sign = sign_a;
                    end else begin
                        sum_mant = aligned_mant_b - aligned_mant_a;
                        result_sign = sign_b;
                    end
                end

                // Zero Result Handling
                if (sum_mant == 0) begin
                    sum <= {1'b0, {EXP_WIDTH{1'b0}}, {MANT_WIDTH{1'b0}}}; // Result is zero
                    exception_flags <= 3'b000;
                end else begin
                    // Normalization
                    if (sum_mant[MANT_WIDTH+1]) begin
                        // Handle overflow in mantissa addition
                        normalized_mant = sum_mant[MANT_WIDTH:1];
                        sum_exp = sum_exp + 1;
                    end else begin
                        normalized_mant = sum_mant[MANT_WIDTH-1:0];
                    end

                    // Rounding
                    // Fix: Implement comprehensive rounding based on rnd_mode
                    case (rnd_mode)
                        3'b000: begin // Round to Nearest, ties to Even (RNE)
                            if (normalized_mant[0] && (normalized_mant[1] || normalized_mant[MANT_WIDTH-1])) begin
                                rounded_mant = normalized_mant + 1'b1;
                                rounded_exp = sum_exp + (rounded_mant[MANT_WIDTH] ? 1'b1 : 1'b0);
                            end else begin
                                rounded_mant = normalized_mant;
                                rounded_exp = sum_exp;
                            end
                        end
                        3'b001: begin // Round towards Zero (RTZ)
                            rounded_mant = normalized_mant;
                            rounded_exp = sum_exp;
                        end
                        3'b010: begin // Round towards Positive Infinity (RTP)
                            if (result_sign == 0 && normalized_mant[0]) begin
                                rounded_mant = normalized_mant + 1'b1;
                                rounded_exp = sum_exp + (rounded_mant[MANT_WIDTH] ? 1'b1 : 1'b0);
                            end else begin
                                rounded_mant = normalized_mant;
                                rounded_exp = sum_exp;
                            end
                        end
                        3'b011: begin // Round towards Negative Infinity (RTN)
                            if (result_sign == 1 && normalized_mant[0]) begin
                                rounded_mant = normalized_mant + 1'b1;
                                rounded_exp = sum_exp + (rounded_mant[MANT_WIDTH] ? 1'b1 : 1'b0);
                            end else begin
                                rounded_mant = normalized_mant;
                                rounded_exp = sum_exp;
                            end
                        end
                        default: begin
                            rounded_mant = normalized_mant;
                            rounded_exp = sum_exp;
                        end
                    endcase

                    // Exception Handling
                    if (rounded_exp >= {EXP_WIDTH{1'b1}}) begin
                        exception_flags <= 3'b010; // Overflow
                        // Fix: Handle overflow condition by setting sum to infinity
                        sum <= {result_sign, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}};
                    end else if (rounded_exp == 0 && rounded_mant == 0) begin
                        exception_flags <= 3'b001; // Underflow
                        // Fix: Handle underflow condition by setting sum to zero
                        sum <= {result_sign, {EXP_WIDTH{1'b0}}, {MANT_WIDTH{1'b0}}};
                    end else begin
                        exception_flags <= 0;
                        // Output Result
                        sum <= {result_sign, rounded_exp, rounded_mant[MANT_WIDTH-1:0]};
                    end
                end
            end
        end
    end

endmodule
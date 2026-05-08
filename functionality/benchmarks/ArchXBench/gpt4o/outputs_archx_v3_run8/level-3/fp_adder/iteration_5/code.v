`timescale 1ns/1ns

// Module for Floating Point Adder
module floating_point_adder #(
    parameter EXP_WIDTH = 8,
    parameter MANT_WIDTH = 23,
    parameter WIDTH = 1 + EXP_WIDTH + MANT_WIDTH
)(
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode,
    output reg [WIDTH-1:0] sum,
    output reg [2:0] exception_flags
);

    // Step 2: Separate sign, exponent, and significand
    wire sign_a, sign_b;
    wire [EXP_WIDTH-1:0] exp_a, exp_b;
    wire [MANT_WIDTH:0] mant_a, mant_b; // Include implicit leading 1

    assign sign_a = a[WIDTH-1];
    assign sign_b = b[WIDTH-1];
    assign exp_a = a[WIDTH-2:MANT_WIDTH];
    assign exp_b = b[WIDTH-2:MANT_WIDTH];
    assign mant_a = |exp_a ? {1'b1, a[MANT_WIDTH-1:0]} : 0; // Implicit leading 1 or zero for denormals
    assign mant_b = |exp_b ? {1'b1, b[MANT_WIDTH-1:0]} : 0;

    // Step 3: Handle special cases (zero, infinity, NaN)
    reg special_case;
    reg [MANT_WIDTH:0] mant_sum;
    always @(*) begin
        special_case = 0;
        exception_flags = 3'b000;
        
        // Check for NaN
        if ((exp_a == {EXP_WIDTH{1'b1}} && mant_a != 0) || (exp_b == {EXP_WIDTH{1'b1}} && mant_b != 0)) begin
            special_case = 1;
            exception_flags[2] = 1; // Set invalid operation flag for NaN
            sum = {1'b1, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // NaN representation
        end
        // Check for Infinity
        else if ((exp_a == {EXP_WIDTH{1'b1}} && mant_a == 0) || (exp_b == {EXP_WIDTH{1'b1}} && mant_b == 0)) begin
            special_case = 1;
            if (a[WIDTH-2:0] == b[WIDTH-2:0]) begin
                sum = (sign_a == sign_b) ? a : {1'b1, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // +Inf + +Inf or -Inf + -Inf
            end else begin
                sum = {1'b1, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // +Inf + -Inf = NaN
            end
            exception_flags[2] = (a[WIDTH-2:0] != b[WIDTH-2:0]); // Invalid flag if +Inf + -Inf
        end
        // Check for Zero
        else if ((a == 0) && (b == 0)) begin
            special_case = 1;
            sum = {sign_a & sign_b, {WIDTH-1{1'b0}}}; // Properly handle +0 and -0
        end
    end

    // Step 4: Exponent alignment
    reg [EXP_WIDTH-1:0] exp_diff;
    reg [MANT_WIDTH:0] aligned_mant_a, aligned_mant_b;
    reg [EXP_WIDTH-1:0] exp_larger;
    always @(*) begin
        if (exp_a > exp_b) begin
            exp_diff = exp_a - exp_b;
            aligned_mant_a = mant_a;
            aligned_mant_b = mant_b >> exp_diff;
            exp_larger = exp_a;
        end else begin
            exp_diff = exp_b - exp_a;
            aligned_mant_a = mant_a >> exp_diff;
            aligned_mant_b = mant_b;
            exp_larger = exp_b;
        end
    end

    // Step 5: Significand addition and subtraction
    reg result_sign;
    always @(*) begin
        if (sign_a == sign_b) begin
            mant_sum = aligned_mant_a + aligned_mant_b;
            result_sign = sign_a;
        end else begin
            if (aligned_mant_a >= aligned_mant_b) begin
                mant_sum = aligned_mant_a - aligned_mant_b;
                result_sign = sign_a;
            end else begin
                mant_sum = aligned_mant_b - aligned_mant_a;
                result_sign = sign_b;
            end
        end
    end

    // Step 6: Normalization
    reg [EXP_WIDTH-1:0] final_exp;
    reg [MANT_WIDTH:0] final_mant;
    always @(*) begin
        final_exp = exp_larger;
        final_mant = mant_sum;
        
        // Normalize the result
        if (final_mant[MANT_WIDTH]) begin
            final_mant = final_mant >> 1;
            final_exp = final_exp + 1;
        end else begin
            while (final_mant[MANT_WIDTH-1] == 0 && final_exp > 0) begin
                final_mant = final_mant << 1;
                final_exp = final_exp - 1;
            end
        end
    end

    // Step 7: Rounding (implementing IEEE 754 rounding modes)
    reg [MANT_WIDTH-1:0] rounded_mant;
    always @(*) begin
        case (rnd_mode)
            3'b000: begin // Round to Nearest (Even)
                if (final_mant[0]) begin
                    rounded_mant = final_mant[MANT_WIDTH:1] + 1;
                end else begin
                    rounded_mant = final_mant[MANT_WIDTH:1];
                end
            end
            3'b001: begin // Round towards Zero
                rounded_mant = final_mant[MANT_WIDTH:1];
            end
            3'b010: begin // Round towards Positive Infinity
                if (result_sign == 0 && final_mant[0]) begin
                    rounded_mant = final_mant[MANT_WIDTH:1] + 1;
                end else begin
                    rounded_mant = final_mant[MANT_WIDTH:1];
                end
            end
            3'b011: begin // Round towards Negative Infinity
                if (result_sign == 1 && final_mant[0]) begin
                    rounded_mant = final_mant[MANT_WIDTH:1] + 1;
                end else begin
                    rounded_mant = final_mant[MANT_WIDTH:1];
                end
            end
            default: begin
                rounded_mant = final_mant[MANT_WIDTH:1];
            end
        endcase
    end

    // Step 8: Compose result into sum
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum <= 0;
        end else if (!special_case) begin
            sum <= {result_sign, final_exp, rounded_mant};
        end
    end

    // Step 9: Exception handling
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            exception_flags <= 3'b000;
        end else begin
            // Overflow detection
            if (final_exp >= {EXP_WIDTH{1'b1}}) begin
                exception_flags[1] = 1;
                sum <= {result_sign, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // Set to infinity
            end
            // Underflow detection (denormalized result)
            if (final_exp == 0 && final_mant != 0) begin
                exception_flags[0] = 1;
            end
        end
    end

endmodule
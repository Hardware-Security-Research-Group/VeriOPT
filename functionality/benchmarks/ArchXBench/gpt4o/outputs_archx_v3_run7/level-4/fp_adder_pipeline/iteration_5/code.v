`timescale 1ns/1ps

// Top-level module for pipelined floating-point adder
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

    // Internal signals for stages
    reg [31:0] a_stage [0:LATENCY-1];
    reg [31:0] b_stage [0:LATENCY-1];
    reg add_sub_stage [0:LATENCY-1];
    reg valid_stage [0:LATENCY-1];

    // Sign, exponent, and fraction extraction
    reg sign_a, sign_b;
    reg [7:0] exp_a, exp_b;
    reg [23:0] frac_a, frac_b;

    // Aligned exponents and significands
    reg [7:0] aligned_exp;
    reg [24:0] shifted_frac_a, shifted_frac_b;
    
    // Sum of significands and normalization
    reg [25:0] sum_frac;  // extra bit for carry
    reg [7:0] norm_exp;
    reg [24:0] norm_frac;

    // Rounded fraction and final result components
    reg [24:0] rounded_frac;
    reg final_sign;
    reg [7:0] final_exp;
    reg [23:0] final_frac;

    integer i;

    // Pipeline registers initialization
    initial begin
        for (i = 0; i < LATENCY; i = i + 1) begin
            a_stage[i] = 32'b0;
            b_stage[i] = 32'b0;
            add_sub_stage[i] = 1'b0;
            valid_stage[i] = 1'b0;
        end
    end

    // Pipeline register shift
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < LATENCY; i = i + 1) begin
                a_stage[i] <= 32'b0;
                b_stage[i] <= 32'b0;
                add_sub_stage[i] <= 1'b0;
                valid_stage[i] <= 1'b0;
            end
        end else begin
            a_stage[0] <= a;
            b_stage[0] <= b;
            add_sub_stage[0] <= add_sub;
            valid_stage[0] <= valid_in;
            for (i = 1; i < LATENCY; i = i + 1) begin
                a_stage[i] <= a_stage[i-1];
                b_stage[i] <= b_stage[i-1];
                add_sub_stage[i] <= add_sub_stage[i-1];
                valid_stage[i] <= valid_stage[i-1];
            end
        end
    end

    // Stage 1: Unpack operands and handle special cases
    always @(posedge clk) begin
        // Extract sign, exponent, and fraction parts
        sign_a <= a_stage[0][31];
        sign_b <= b_stage[0][31] ^ add_sub_stage[0];  // Flip sign for subtraction
        exp_a <= a_stage[0][30:23];
        exp_b <= b_stage[0][30:23];
        frac_a <= (exp_a == 8'b0) ? {1'b0, a_stage[0][22:0]} : {1'b1, a_stage[0][22:0]};
        frac_b <= (exp_b == 8'b0) ? {1'b0, b_stage[0][22:0]} : {1'b1, b_stage[0][22:0]};

        // Handle special cases like NaN and infinity
        if ((exp_a == 8'hFF && frac_a != 0) || (exp_b == 8'hFF && frac_b != 0)) begin
            // NaN propagation
            result <= 32'h7FC00000;
            valid_out <= valid_stage[LATENCY-1];
        end else if (exp_a == 8'hFF) begin
            // Infinity propagation
            result <= {sign_a, 8'hFF, 23'b0};
            valid_out <= valid_stage[LATENCY-1];
        end else if (exp_b == 8'hFF) begin
            result <= {sign_b, 8'hFF, 23'b0};
            valid_out <= valid_stage[LATENCY-1];
        end
    end

    // Stage 2: Exponent alignment and significand shift
    always @(posedge clk) begin
        if (exp_a > exp_b) begin
            aligned_exp <= exp_a;
            shifted_frac_a <= frac_a;
            shifted_frac_b <= frac_b >> (exp_a - exp_b);
        end else begin
            aligned_exp <= exp_b;
            shifted_frac_a <= frac_a >> (exp_b - exp_a);
            shifted_frac_b <= frac_b;
        end
    end

    // Stage 3: Add/Subtract significands
    always @(posedge clk) begin
        if (sign_a == sign_b) begin
            sum_frac <= {1'b0, shifted_frac_a} + {1'b0, shifted_frac_b};  // Addition
        end else begin
            if (shifted_frac_a >= shifted_frac_b) begin
                sum_frac <= {1'b0, shifted_frac_a} - {1'b0, shifted_frac_b};  // Subtraction
                final_sign <= sign_a;
            end else begin
                sum_frac <= {1'b0, shifted_frac_b} - {1'b0, shifted_frac_a};  // Ensure positive result
                final_sign <= ~sign_a;
            end
        end
    end

    // Stage 4: Normalize result
    always @(posedge clk) begin
        norm_exp <= aligned_exp;
        if (sum_frac[25] == 1'b1) begin
            norm_frac <= sum_frac[25:1];  // Normalize if carry out
            norm_exp <= norm_exp + 1;
        end else begin
            norm_frac <= sum_frac[24:0];
            integer shift_count;  // Prevent infinite loop
            shift_count = 0;
            while (norm_frac[24] == 0 && norm_exp > 0 && shift_count < 24) begin
                norm_frac <= norm_frac << 1;
                norm_exp <= norm_exp - 1;
                shift_count = shift_count + 1;
            end
        end
    end

    // Stage 5: Round and pack into IEEE-754 format
    always @(posedge clk) begin
        if (norm_frac[0] == 1'b1) begin
            rounded_frac <= norm_frac + 1;
        end else begin
            rounded_frac <= norm_frac;
        end
        final_exp <= norm_exp;
        final_frac <= rounded_frac[23:1];
    end

    // Output stage
    always @(posedge clk) begin
        result <= {final_sign, final_exp, final_frac};
        valid_out <= valid_stage[LATENCY-1];  // Ensure valid signal is correctly propagated
    end

endmodule
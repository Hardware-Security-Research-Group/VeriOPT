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
    assign mant_a = {1'b1, a[MANT_WIDTH-1:0]}; // Implicit leading 1
    assign mant_b = {1'b1, b[MANT_WIDTH-1:0]}; // Implicit leading 1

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
        else if (exp_a == {EXP_WIDTH{1'b1}} || exp_b == {EXP_WIDTH{1'b1}}) begin
            special_case = 1;
            sum = (mant_a == 0) ? a : b; // Preserve the infinity
        end
        // Check for Zero
        else if ((a == 0) || (b == 0)) begin
            special_case = 1;
            sum = (a == 0) ? b : a; // Return the non-zero operand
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

    // Step 5: Significand addition
    always @(*) begin
        if (sign_a == sign_b) begin
            mant_sum = aligned_mant_a + aligned_mant_b;
        end else begin
            if (aligned_mant_a >= aligned_mant_b) begin
                mant_sum = aligned_mant_a - aligned_mant_b;
            end else begin
                mant_sum = aligned_mant_b - aligned_mant_a;
            end
        end
    end

    // Step 6: Normalization
    reg [EXP_WIDTH-1:0] final_exp;
    reg [MANT_WIDTH:0] final_mant;
    always @(*) begin
        if (mant_sum[MANT_WIDTH]) begin
            final_exp = exp_larger + 1;
            final_mant = mant_sum >> 1;
        end else begin
            final_exp = exp_larger;
            final_mant = mant_sum;
        end
    end

    // Step 7: Rounding (basic round to nearest)
    reg [MANT_WIDTH-1:0] rounded_mant;
    always @(*) begin
        rounded_mant = final_mant[MANT_WIDTH-1:0]; // Default rounding
        if (rnd_mode == 3'b000 && final_mant[0] == 1) begin // Example for round to nearest
            rounded_mant = final_mant[MANT_WIDTH-1:0] + 1;
        end
    end

    // Step 8: Compose result into sum
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum <= 0;
        end else if (!special_case) begin
            sum <= {sign_a, final_exp, rounded_mant};
        end
    end

    // Step 9: Exception handling
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            exception_flags <= 3'b000;
        end else begin
            // Example logic for overflow
            if (final_exp == {EXP_WIDTH{1'b1}}) exception_flags[1] = 1; // Overflow
            // Example logic for underflow
            if (final_exp == 0) exception_flags[0] = 1; // Underflow
        end
    end

endmodule
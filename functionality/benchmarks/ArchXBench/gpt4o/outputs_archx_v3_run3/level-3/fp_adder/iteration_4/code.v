`timescale 1ns/1ps

// Top-level module for Floating Point Adder
module floating_point_adder #(
    parameter WIDTH = 32, // Width for single precision
    parameter EXP_WIDTH = 8, // Exponent width
    parameter MANT_WIDTH = 23 // Mantissa width
)(
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode, // Optional: controls rounding mode
    output reg [WIDTH-1:0] sum,
    output reg [2:0] exception_flags
);

    // Define parameters
    localparam BIAS = (1 << (EXP_WIDTH - 1)) - 1; // Bias for the exponent

    // Internal Registers and Wires
    reg sign_a, sign_b;
    reg [EXP_WIDTH-1:0] exp_a, exp_b;
    reg [MANT_WIDTH:0] mant_a, mant_b; // Include implicit leading 1
    reg [MANT_WIDTH:0] aligned_mant_a, aligned_mant_b;
    reg [EXP_WIDTH-1:0] aligned_exp;
    reg result_sign;
    reg [EXP_WIDTH:0] result_exp;
    reg [MANT_WIDTH+1:0] result_mant; // Extra bits for overflow during addition

    // Step 3: Input Separation
    always @* begin
        sign_a = a[WIDTH-1];
        sign_b = b[WIDTH-1];
        exp_a = a[WIDTH-2:MANT_WIDTH];
        exp_b = b[WIDTH-2:MANT_WIDTH];
        mant_a = (exp_a == 0) ? {1'b0, a[MANT_WIDTH-1:0]} : {1'b1, a[MANT_WIDTH-1:0]}; // Handle denormalized
        mant_b = (exp_b == 0) ? {1'b0, b[MANT_WIDTH-1:0]} : {1'b1, b[MANT_WIDTH-1:0]}; // Handle denormalized
    end

    // Step 4: Exponent Alignment
    always @* begin
        if (exp_a > exp_b) begin
            aligned_exp = exp_a;
            aligned_mant_a = mant_a;
            aligned_mant_b = mant_b >> (exp_a - exp_b);
        end else begin
            aligned_exp = exp_b;
            aligned_mant_a = mant_a >> (exp_b - exp_a);
            aligned_mant_b = mant_b;
        end
    end

    // Step 5: Significand Addition/Subtraction
    always @* begin
        if (sign_a == sign_b) begin
            // Same sign, perform addition
            result_mant = aligned_mant_a + aligned_mant_b;
            result_sign = sign_a;
        end else begin
            // Different signs, perform subtraction
            if (aligned_mant_a >= aligned_mant_b) begin
                result_mant = aligned_mant_a - aligned_mant_b;
                result_sign = sign_a;
            end else begin
                result_mant = aligned_mant_b - aligned_mant_a;
                result_sign = sign_b;
            end
        end
    end

    // Step 6: Normalization with progress indicator
    always @* begin
        if (result_mant[MANT_WIDTH+1]) begin
            // Result is too large, shift right
            result_mant = result_mant >> 1;
            result_exp = aligned_exp + 1;
        end else begin
            // Normalize result
            result_exp = aligned_exp;
            integer shift_count; // Declare shift_count here
            shift_count = 0; // Initialize shift_count
            for (integer i = 0; i < MANT_WIDTH+1; i = i + 1) begin
                if (result_mant[MANT_WIDTH] == 0 && result_exp > 0) begin
                    result_mant = result_mant << 1;
                    result_exp = result_exp - 1;
                    shift_count = shift_count + 1;
                    if (shift_count > MANT_WIDTH) begin
                        // Safety break to prevent infinite loop
                        break;
                    end
                end else begin
                    break;
                end
            end
        end
    end

    // Step 7: Rounding (Implemented)
    always @* begin
        case (rnd_mode)
            3'b000: begin // Round to nearest
                if (result_mant[0]) begin
                    result_mant = result_mant + 1'b1;
                    if (result_mant[MANT_WIDTH+1]) begin
                        result_mant = result_mant >> 1;
                        result_exp = result_exp + 1;
                    end
                end
            end
            3'b001: ; // Round toward zero (no change needed)
            3'b010: begin // Round toward +inf
                if (result_sign == 0 && result_mant[0]) begin
                    result_mant = result_mant + 1'b1;
                    if (result_mant[MANT_WIDTH+1]) begin
                        result_mant = result_mant >> 1;
                        result_exp = result_exp + 1;
                    end
                end
            end
            3'b011: begin // Round toward -inf
                if (result_sign == 1 && result_mant[0]) begin
                    result_mant = result_mant + 1'b1;
                    if (result_mant[MANT_WIDTH+1]) begin
                        result_mant = result_mant >> 1;
                        result_exp = result_exp + 1;
                    end
                end
            end
            default: ; // Default rounding
        endcase
    end

    // Step 8: Exception Handling
    always @* begin
        exception_flags = 3'b000; // Default to no exceptions
        if (result_exp >= (1 << EXP_WIDTH)) begin
            exception_flags[0] = 1; // Overflow
            result_exp = {EXP_WIDTH{1'b1}}; // Set to max exponent
            result_mant = 0;
        end else if (result_exp == 0 && result_mant[MANT_WIDTH] == 0) begin
            exception_flags[1] = 1; // Underflow
        end
        if ((exp_a == (1 << EXP_WIDTH)-1 && mant_a != 0) ||
            (exp_b == (1 << EXP_WIDTH)-1 && mant_b != 0)) begin
            exception_flags[2] = 1; // NaN detected
            result_exp = {EXP_WIDTH{1'b1}};
            result_mant = {MANT_WIDTH{1'b1}};
        end
    end

    // Step 9: Result Assembly
    always @* begin
        sum = {result_sign, result_exp[EXP_WIDTH-1:0], result_mant[MANT_WIDTH-1:0]};
    end

endmodule
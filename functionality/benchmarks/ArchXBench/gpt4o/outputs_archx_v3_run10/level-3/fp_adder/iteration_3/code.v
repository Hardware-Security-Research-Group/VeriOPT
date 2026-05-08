module floating_point_adder #(
    parameter EXP_WIDTH = 8,
    parameter MANT_WIDTH = 23,
    parameter WIDTH = 1 + EXP_WIDTH + MANT_WIDTH // Sign bit + Exponent + Mantissa
)(
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode, // Rounding mode control
    output reg [WIDTH-1:0] sum,
    output reg [2:0] exception_flags
);

// Internal signal declarations
reg sign_a, sign_b;
reg [EXP_WIDTH-1:0] exp_a, exp_b;
reg [MANT_WIDTH:0] mant_a, mant_b; // Include implicit leading 1

reg [EXP_WIDTH:0] exp_diff;
reg [MANT_WIDTH:0] aligned_mant_a, aligned_mant_b;

reg [MANT_WIDTH+1:0] result_mant; // Extra bit for carry
reg [EXP_WIDTH:0] result_exp;
reg result_sign;

reg [MANT_WIDTH:0] rounded_mant;
reg [EXP_WIDTH:0] normalized_exp;

// Exception flags
localparam EXC_OVERFLOW = 3'b001;
localparam EXC_UNDERFLOW = 3'b010;
localparam EXC_INVALID = 3'b100;

// Extract sign, exponent, and significand
always @(*) begin
    sign_a = a[WIDTH-1];
    sign_b = b[WIDTH-1];
    exp_a = a[WIDTH-2:MANT_WIDTH];
    exp_b = b[WIDTH-2:MANT_WIDTH];
    mant_a = {1'b1, a[MANT_WIDTH-1:0]}; // Add implicit leading 1
    mant_b = {1'b1, b[MANT_WIDTH-1:0]}; // Add implicit leading 1
end

// Special case handling
always @(*) begin
    // NaN detection
    if ((exp_a == {EXP_WIDTH{1'b1}} && mant_a != 0) || 
        (exp_b == {EXP_WIDTH{1'b1}} && mant_b != 0)) begin
        sum = {1'b0, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // NaN representation
        exception_flags = EXC_INVALID;
    end
    // Infinity handling
    else if ((exp_a == {EXP_WIDTH{1'b1}} && mant_a == 0) || 
             (exp_b == {EXP_WIDTH{1'b1}} && mant_b == 0)) begin
        if (sign_a == sign_b) begin
            sum = {sign_a, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // Infinity representation
            exception_flags = 3'b000;
        end else begin
            sum = {1'b0, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // NaN representation
            exception_flags = EXC_INVALID;
        end
    end
    // Zero handling
    else if ((exp_a == 0 && mant_a == 0) && (exp_b == 0 && mant_b == 0)) begin
        sum = {sign_a & sign_b, {EXP_WIDTH{1'b0}}, {MANT_WIDTH{1'b0}}};
        exception_flags = 3'b000;
    end
    else begin
        // Exponent alignment
        if (exp_a > exp_b) begin
            exp_diff = exp_a - exp_b;
            aligned_mant_a = mant_a;
            aligned_mant_b = mant_b >> exp_diff;
            result_exp = exp_a;
        end else begin
            exp_diff = exp_b - exp_a;
            aligned_mant_a = mant_a >> exp_diff;
            aligned_mant_b = mant_b;
            result_exp = exp_b;
        end

        // Significand addition/subtraction
        if (sign_a == sign_b) begin
            result_mant = aligned_mant_a + aligned_mant_b;
            result_sign = sign_a;
        end else begin
            if (aligned_mant_a >= aligned_mant_b) begin
                result_mant = aligned_mant_a - aligned_mant_b;
                result_sign = sign_a;
            end else begin
                result_mant = aligned_mant_b - aligned_mant_a;
                result_sign = sign_b;
            end
        end

        // Normalization
        if (result_mant[MANT_WIDTH+1]) begin
            // Left shift needed
            rounded_mant = result_mant[MANT_WIDTH:1];
            normalized_exp = result_exp + 1;
        end else begin
            // Normalize if subnormal
            while (result_mant[MANT_WIDTH] == 0 && normalized_exp > 0) begin
                result_mant = result_mant << 1;
                normalized_exp = normalized_exp - 1;
            end
            rounded_mant = result_mant[MANT_WIDTH:0];
        end

        // Rounding (use rnd_mode for different rounding strategies)
        case (rnd_mode)
            3'b000: begin // Round to nearest even
                if (rounded_mant[0]) begin
                    rounded_mant = rounded_mant + 1;
                    if (rounded_mant == 0) begin
                        normalized_exp = normalized_exp + 1;
                    end
                end
            end
            3'b001: begin // Round toward zero
                // No additional action needed
            end
            3'b010: begin // Round toward positive infinity
                if (!result_sign && rounded_mant[0]) begin
                    rounded_mant = rounded_mant + 1;
                    if (rounded_mant == 0) begin
                        normalized_exp = normalized_exp + 1;
                    end
                end
            end
            3'b011: begin // Round toward negative infinity
                if (result_sign && rounded_mant[0]) begin
                    rounded_mant = rounded_mant + 1;
                    if (rounded_mant == 0) begin
                        normalized_exp = normalized_exp + 1;
                    end
                end
            end
            default: begin // Default to round to nearest even
                if (rounded_mant[0]) begin
                    rounded_mant = rounded_mant + 1;
                    if (rounded_mant == 0) begin
                        normalized_exp = normalized_exp + 1;
                    end
                end
            end
        endcase

        // Output assignment
        sum = {result_sign, normalized_exp[EXP_WIDTH-1:0], rounded_mant[MANT_WIDTH-1:0]};

        // Exception handling
        exception_flags = 3'b000;
        if (normalized_exp >= (1 << EXP_WIDTH)) begin
            exception_flags = EXC_OVERFLOW;
            sum = {result_sign, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // Infinity
        end else if (normalized_exp == 0 && rounded_mant == 0) begin
            exception_flags = EXC_UNDERFLOW;
        end
    end
end

endmodule
// Define parameters and constants
parameter WIDTH = 32;
parameter EXP_WIDTH = 8;
parameter MANT_WIDTH = 23;

// Define rounding modes
parameter ROUND_TO_NEAREST = 3'b000;
parameter ROUND_TOWARD_ZERO = 3'b001;
parameter ROUND_TOWARD_INFINITY = 3'b010;
parameter ROUND_TOWARD_NEG_INFINITY = 3'b011;

// Helper module for floating point addition
module floating_point_adder #(
    parameter WIDTH = 32 // Define WIDTH parameter
) (
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode,
    output reg [WIDTH-1:0] sum,
    output reg [2:0] exception_flags
);

// Separate Sign, Exponent, and Significand
reg [EXP_WIDTH-1:0] exp_a;
reg [MANT_WIDTH-1:0] mant_a;
reg sign_a;
reg [EXP_WIDTH-1:0] exp_b;
reg [MANT_WIDTH-1:0] mant_b;
reg sign_b;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        exp_a <= 'd0;
        mant_a <= 'd0;
        sign_a <= 'd0;
        exp_b <= 'd0;
        mant_b <= 'd0;
        sign_b <= 'd0;
    end else begin
        // Step 2: Separate Sign, Exponent, and Significand
        exp_a <= a[WIDTH-1:WIDTH-EXP_WIDTH];
        mant_a <= a[WIDTH-EXP_WIDTH-1:0];
        sign_a <= a[WIDTH-1];
        exp_b <= b[WIDTH-1:WIDTH-EXP_WIDTH];
        mant_b <= b[WIDTH-EXP_WIDTH-1:0];
        sign_b <= b[WIDTH-1];
    end
end

// Exponent Alignment
reg [EXP_WIDTH-1:0] aligned_exp;
reg [MANT_WIDTH-1:0] aligned_mant_a;
reg [MANT_WIDTH-1:0] aligned_mant_b;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        aligned_exp <= 'd0;
        aligned_mant_a <= 'd0;
        aligned_mant_b <= 'd0;
    end else begin
        // Step 3: Exponent Alignment
        if (exp_a > exp_b) begin
            aligned_exp <= exp_a;
            aligned_mant_a <= mant_a;
            aligned_mant_b <= mant_b >> (exp_a - exp_b);
        end else if (exp_a < exp_b) begin
            aligned_exp <= exp_b;
            aligned_mant_a <= mant_a >> (exp_b - exp_a);
            aligned_mant_b <= mant_b;
        end else if (exp_a == exp_b && mant_a != mant_b) begin
            // Handle equal exponents and different significands
            aligned_exp <= exp_a;
            aligned_mant_a <= mant_a;
            aligned_mant_b <= mant_b;
        end else begin
            aligned_exp <= exp_a;
            aligned_mant_a <= mant_a;
            aligned_mant_b <= mant_b;
        end
    end
end

// Significand Addition
reg [MANT_WIDTH-1:0] sum_mant;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        sum_mant <= 'd0;
    end else begin
        // Step 4: Significand Addition
        if (sign_a == sign_b) begin
            sum_mant <= aligned_mant_a + aligned_mant_b;
            if (sum_mant[MANT_WIDTH-1]) begin
                // Handle significand overflow
                aligned_exp <= aligned_exp + 1;
                sum_mant <= sum_mant >> 1;
            end
        end else begin
            sum_mant <= aligned_mant_a - aligned_mant_b;
        end
    end
end

// Normalization
reg [EXP_WIDTH-1:0] normalized_exp;
reg [MANT_WIDTH-1:0] normalized_mant;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        normalized_exp <= 'd0;
        normalized_mant <= 'd0;
    end else begin
        // Step 5: Normalization
        if (sum_mant[MANT_WIDTH-1]) begin
            normalized_exp <= aligned_exp + 1;
            normalized_mant <= sum_mant >> 1;
        end else if (sum_mant == 'd0) begin
            // Handle zero normalized significand
            normalized_exp <= 'd0;
            normalized_mant <= 'd0;
        end else begin
            normalized_exp <= aligned_exp;
            normalized_mant <= sum_mant;
        end
    end
end

// Rounding
reg [MANT_WIDTH-1:0] rounded_mant;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        rounded_mant <= 'd0;
    end else begin
        // Step 6: Rounding
        case (rnd_mode)
            ROUND_TO_NEAREST: begin
                if (sum_mant[MANT_WIDTH-1]) begin
                    rounded_mant <= normalized_mant + 1;
                end else begin
                    rounded_mant <= normalized_mant;
                end
            end
            ROUND_TOWARD_ZERO: begin
                rounded_mant <= normalized_mant;
            end
            ROUND_TOWARD_INFINITY: begin
                if (sign_a == 1'b1) begin
                    rounded_mant <= normalized_mant + 1;
                end else begin
                    rounded_mant <= normalized_mant;
                end
            end
            ROUND_TOWARD_NEG_INFINITY: begin
                if (sign_a == 1'b0) begin
                    rounded_mant <= normalized_mant + 1;
                end else begin
                    rounded_mant <= normalized_mant;
                end
            end
            default: begin
                // Default to round-to-nearest mode
                if (sum_mant[MANT_WIDTH-1]) begin
                    rounded_mant <= normalized_mant + 1;
                end else begin
                    rounded_mant <= normalized_mant;
                end
            end
        endcase
    end
end

// Exception Detection
reg [2:0] exceptions;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        exceptions <= 'd0;
    end else begin
        // Step 7: Exception Detection
        if (a[WIDTH-1:WIDTH-EXP_WIDTH] == 'd0 && a[WIDTH-EXP_WIDTH-1:0] == 'd0 && b[WIDTH-1:WIDTH-EXP_WIDTH] == 'd0 && b[WIDTH-EXP_WIDTH-1:0] == 'd0) begin
            // Handle zero input operands
            exceptions <= 3'b001; // Underflow
        end else if (a[WIDTH-1:WIDTH-EXP_WIDTH] == {EXP_WIDTH{1'b1}} || b[WIDTH-1:WIDTH-EXP_WIDTH] == {EXP_WIDTH{1'b1}}) begin
            // Handle infinity input operands
            exceptions <= 3'b010; // Overflow
        end else if (a[WIDTH-1:WIDTH-EXP_WIDTH] == 'd0 && a[WIDTH-EXP_WIDTH-1:0] != 'd0 || b[WIDTH-1:WIDTH-EXP_WIDTH] == 'd0 && b[WIDTH-EXP_WIDTH-1:0] != 'd0) begin
            // Handle NaN input operands
            exceptions <= 3'b100; // Invalid operation
        end else begin
            exceptions <= 'd0;
        end
    end
end

// Result Formation
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        sum <= 'd0;
        exception_flags <= 'd0;
    end else begin
        // Step 8: Result Formation
        sum <= {sign_a, normalized_exp, rounded_mant};
        exception_flags <= exceptions;
        if (sum[WIDTH-1:WIDTH-EXP_WIDTH] == 'd0 && sum[WIDTH-EXP_WIDTH-1:0] == 'd0) begin
            // Handle zero result
            exception_flags <= 3'b001; // Underflow
        end else if (sum[WIDTH-1:WIDTH-EXP_WIDTH] == {EXP_WIDTH{1'b1}}) begin
            // Handle infinity result
            exception_flags <= 3'b010; // Overflow
        end else if (sum[WIDTH-1:WIDTH-EXP_WIDTH] == 'd0 && sum[WIDTH-EXP_WIDTH-1:0] != 'd0) begin
            // Handle NaN result
            exception_flags <= 3'b100; // Invalid operation
        end
    end
end

endmodule
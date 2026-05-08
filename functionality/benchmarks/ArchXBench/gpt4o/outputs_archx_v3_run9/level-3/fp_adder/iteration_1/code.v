module floating_point_adder #(
    parameter EXP_WIDTH = 8,
    parameter MANT_WIDTH = 23,
    parameter WIDTH = 1 + EXP_WIDTH + MANT_WIDTH // Sign bit + Exponent + Mantissa
)(
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode, // Optional: controls rounding mode
    output reg [WIDTH-1:0] sum,
    output reg [2:0] exception_flags
);

// Internal signals for sign, exponent, and mantissa
wire sign_a, sign_b;
wire [EXP_WIDTH-1:0] exp_a, exp_b;
wire [MANT_WIDTH:0] mant_a, mant_b; // Include hidden bit

// Step 1: Exponent Alignment
// 1a. Extract sign, exponent, and mantissa
assign sign_a = a[WIDTH-1];
assign exp_a = a[WIDTH-2:MANT_WIDTH];
assign mant_a = {1'b1, a[MANT_WIDTH-1:0]}; // Add hidden bit

assign sign_b = b[WIDTH-1];
assign exp_b = b[WIDTH-2:MANT_WIDTH];
assign mant_b = {1'b1, b[MANT_WIDTH-1:0]}; // Add hidden bit

// 1b. Align exponents
wire [EXP_WIDTH-1:0] exp_diff;
wire [MANT_WIDTH:0] aligned_mant_a, aligned_mant_b;
wire [EXP_WIDTH-1:0] aligned_exp;

// Calculate exponent difference
assign exp_diff = (exp_a >= exp_b) ? (exp_a - exp_b) : (exp_b - exp_a);

// Align the smaller exponent
assign aligned_exp = (exp_a >= exp_b) ? exp_a : exp_b;
assign aligned_mant_a = (exp_a >= exp_b) ? mant_a : (mant_a >> exp_diff);
assign aligned_mant_b = (exp_a >= exp_b) ? (mant_b >> exp_diff) : mant_b;

// Step 2: Significand Addition
reg [MANT_WIDTH+1:0] mant_sum; // Extra bit for carry
reg result_sign; // Changed from wire to reg to allow procedural assignment

// 2a. Add or subtract significands based on signs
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

// Step 3: Normalization
reg [MANT_WIDTH:0] normalized_mant;
reg [EXP_WIDTH-1:0] normalized_exp;

// 3a & 3b. Normalize result
always @(*) begin
    if (mant_sum[MANT_WIDTH+1]) begin
        // If carry-out, shift right
        normalized_mant = mant_sum[MANT_WIDTH+1:1];
        normalized_exp = aligned_exp + 1;
    end else begin
        // Normalize left
        normalized_mant = mant_sum[MANT_WIDTH:0];
        normalized_exp = aligned_exp;
        while (normalized_mant[MANT_WIDTH] == 0 && normalized_exp > 0) begin
            normalized_mant = normalized_mant << 1;
            normalized_exp = normalized_exp - 1;
        end
    end
end

// Step 4: Rounding
reg [MANT_WIDTH-1:0] rounded_mantissa;

// 4a & 4b. Apply rounding based on rnd_mode
always @(*) begin
    rounded_mantissa = normalized_mant[MANT_WIDTH-1:0];
    case (rnd_mode)
        3'b000: begin // round to nearest
            if (normalized_mant[0] == 1) rounded_mantissa = rounded_mantissa + 1;
        end
        3'b001: begin // round toward zero (truncate)
            // No additional action needed
        end
        // Add more rounding modes as needed
        default: begin
            // Default to round to nearest
            if (normalized_mant[0] == 1) rounded_mantissa = rounded_mantissa + 1;
        end
    endcase
end

// Step 5: Exception Handling
reg [2:0] exceptions;

// 5a. Detect special cases and set exception flags
always @(*) begin
    exceptions = 3'b000; // Default: no exceptions
    if (exp_a == {EXP_WIDTH{1'b1}} || exp_b == {EXP_WIDTH{1'b1}}) begin
        // Infinity or NaN
        if (mant_a[MANT_WIDTH-1:0] != 0 || mant_b[MANT_WIDTH-1:0] != 0) begin
            // NaN case
            exceptions = 3'b100; // Invalid operation
            sum = {1'b1, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // NaN
        end else begin
            // Infinity case
            sum = {result_sign, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // Infinity
        end
    end else if (exp_a == 0 || exp_b == 0) begin
        // Zero cases
        sum = {result_sign, {EXP_WIDTH{1'b0}}, {MANT_WIDTH{1'b0}}}; // Zero
    end else begin
        // Normal operation
        sum = {result_sign, normalized_exp, rounded_mantissa};
    end
end

// 5b. Overflow/Underflow detection
always @(*) begin
    if (normalized_exp >= {EXP_WIDTH{1'b1}}) begin
        exceptions[1] = 1; // Overflow
    end else if (normalized_exp == 0) begin
        exceptions[0] = 1; // Underflow
    end else begin
        exceptions[1:0] = 2'b00; // No overflow or underflow
    end
end

// Step 6: Output Generation
// 6a & 6b. Assign outputs
always @(posedge clk or posedge rst) begin
    if (rst) begin
        sum <= 0;
        exception_flags <= 0;
    end else begin
        exception_flags <= exceptions;
    end
end

endmodule
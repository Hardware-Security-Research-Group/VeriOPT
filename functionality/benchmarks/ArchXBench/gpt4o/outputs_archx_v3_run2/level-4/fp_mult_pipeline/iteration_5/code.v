module fp_mult_pipeline #(
    parameter LATENCY = 5
) (
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input valid_in,
    output reg [31:0] result,
    output reg valid_out
);

// Parameter Definitions
localparam EXP_WIDTH = 8;
localparam MANT_WIDTH = 23;
localparam TOTAL_WIDTH = 32;
localparam BIAS = (1 << (EXP_WIDTH - 1)) - 1;
localparam MAX_EXP = (1 << EXP_WIDTH) - 1;
localparam MIN_EXP = 1;

// Stage 1: Input Unpacking and Special Case Detection
reg sign_a, sign_b;
reg [EXP_WIDTH-1:0] exponent_a, exponent_b;
reg [MANT_WIDTH:0] mantissa_a, mantissa_b;
reg [2:0] special_case_a, special_case_b;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        sign_a <= 0;
        sign_b <= 0;
        exponent_a <= 0;
        exponent_b <= 0;
        mantissa_a <= 0;
        mantissa_b <= 0;
        special_case_a <= 0;
        special_case_b <= 0;
    end else if (valid_in) begin
        sign_a <= a[TOTAL_WIDTH-1];
        sign_b <= b[TOTAL_WIDTH-1];
        exponent_a <= a[TOTAL_WIDTH-2:MANT_WIDTH];
        exponent_b <= b[TOTAL_WIDTH-2:MANT_WIDTH];
        mantissa_a <= (exponent_a == 0) ? {1'b0, a[MANT_WIDTH-1:0]} : {1'b1, a[MANT_WIDTH-1:0]};
        mantissa_b <= (exponent_b == 0) ? {1'b0, b[MANT_WIDTH-1:0]} : {1'b1, b[MANT_WIDTH-1:0]};

        // Improved Special Case Detection
        special_case_a <= (exponent_a == MAX_EXP && a[MANT_WIDTH-1:0] != 0) ? 3'b001 : // NaN
                          (exponent_a == MAX_EXP) ? 3'b010 : // Infinity
                          (a == 32'b0) ? 3'b100 : // Zero
                          3'b000; // Normal
        special_case_b <= (exponent_b == MAX_EXP && b[MANT_WIDTH-1:0] != 0) ? 3'b001 : // NaN
                          (exponent_b == MAX_EXP) ? 3'b010 : // Infinity
                          (b == 32'b0) ? 3'b100 : // Zero
                          3'b000; // Normal
    end
end

// Intermediate pipeline registers for Stage 2
reg [EXP_WIDTH:0] exp_sum;
reg [MANT_WIDTH*2-1:0] mantissa_product;
reg sign_product;
reg [2:0] special_case_a_reg, special_case_b_reg;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        exp_sum <= 0;
        mantissa_product <= 0;
        sign_product <= 0;
        special_case_a_reg <= 0;
        special_case_b_reg <= 0;
    end else begin
        if (valid_in) begin
            // Handle special cases early to avoid unnecessary computation
            if (special_case_a == 3'b001 || special_case_b == 3'b001) begin // NaN
                special_case_a_reg <= 3'b001;
            end else if (special_case_a == 3'b010 || special_case_b == 3'b010) begin // Infinity
                special_case_a_reg <= 3'b010;
            end else if (special_case_a == 3'b100 || special_case_b == 3'b100) begin // Zero
                special_case_a_reg <= 3'b100;
            end else begin
                exp_sum <= exponent_a + exponent_b - BIAS;
                mantissa_product <= mantissa_a * mantissa_b;
                sign_product <= sign_a ^ sign_b;
                special_case_a_reg <= special_case_a;
                special_case_b_reg <= special_case_b;
            end
        end
    end
end

// Intermediate pipeline registers for Stage 3
reg [EXP_WIDTH:0] exp_normalized;
reg [MANT_WIDTH:0] mantissa_normalized;
reg [2:0] special_case_a_reg2, special_case_b_reg2;
reg sign_product_reg;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        exp_normalized <= 0;
        mantissa_normalized <= 0;
        special_case_a_reg2 <= 0;
        special_case_b_reg2 <= 0;
        sign_product_reg <= 0;
    end else begin
        if (special_case_a_reg != 3'b000) begin
            // Propagate special cases without further computation
            special_case_a_reg2 <= special_case_a_reg;
            special_case_b_reg2 <= special_case_b_reg;
        end else begin
            // Normalize the mantissa
            if (mantissa_product[MANT_WIDTH*2-1] == 1) begin
                mantissa_normalized <= mantissa_product[MANT_WIDTH*2-1:MANT_WIDTH-1];
                exp_normalized <= exp_sum + 1;
            end else begin
                mantissa_normalized <= mantissa_product[MANT_WIDTH*2-2:MANT_WIDTH-2];
                exp_normalized <= exp_sum;
            end
            special_case_a_reg2 <= special_case_a_reg;
            special_case_b_reg2 <= special_case_b_reg;
            sign_product_reg <= sign_product;
        end
    end
end

// Intermediate pipeline registers for Stage 4 with Rounding Logic
reg [EXP_WIDTH:0] exp_rounded;
reg [MANT_WIDTH-1:0] mantissa_rounded;
reg [2:0] special_case_a_reg3, special_case_b_reg3;
reg sign_product_reg2;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        exp_rounded <= 0;
        mantissa_rounded <= 0;
        special_case_a_reg3 <= 0;
        special_case_b_reg3 <= 0;
        sign_product_reg2 <= 0;
    end else begin
        if (special_case_a_reg2 != 3'b000) begin
            // Propagate special cases without further computation
            special_case_a_reg3 <= special_case_a_reg2;
            special_case_b_reg3 <= special_case_b_reg2;
        end else begin
            // Implement Rounding Logic with guard, round, and sticky bits
            reg guard_bit, round_bit, sticky_bit;
            guard_bit = mantissa_product[MANT_WIDTH-2];
            round_bit = mantissa_product[MANT_WIDTH-3];
            sticky_bit = |mantissa_product[MANT_WIDTH-4:0];
            
            if (guard_bit && (round_bit || sticky_bit || mantissa_normalized[0])) begin
                mantissa_rounded <= mantissa_normalized + 1;
                if (mantissa_rounded == 0) begin
                    exp_rounded <= exp_normalized + 1;
                end else begin
                    exp_rounded <= exp_normalized;
                end
            end else begin
                mantissa_rounded <= mantissa_normalized;
                exp_rounded <= exp_normalized;
            end
            
            special_case_a_reg3 <= special_case_a_reg2;
            special_case_b_reg3 <= special_case_b_reg2;
            sign_product_reg2 <= sign_product_reg;
        end
    end
end

// Stage 5: Special Cases and Output Packing
always @(posedge clk or posedge rst) begin
    if (rst) begin
        result <= 0;
        valid_out <= 0;
    end else begin
        valid_out <= valid_pipe[LATENCY-1]; // Ensure valid_out is delayed by pipeline stages

        if (special_case_a_reg3 == 3'b001 || special_case_b_reg3 == 3'b001) begin
            // NaN
            result <= {1'b0, MAX_EXP, 1'b1, {MANT_WIDTH-1{1'b0}}};
        end else if (special_case_a_reg3 == 3'b010 || special_case_b_reg3 == 3'b010) begin
            // Infinity
            result <= {sign_product_reg2, MAX_EXP, {MANT_WIDTH{1'b0}}};
        end else if (special_case_a_reg3 == 3'b100 || special_case_b_reg3 == 3'b100) begin
            // Zero
            result <= {sign_product_reg2, {EXP_WIDTH+MANT_WIDTH{1'b0}}};
        end else begin
            // Normal Case
            if (exp_rounded >= MAX_EXP) begin
                // Overflow
                result <= {sign_product_reg2, MAX_EXP, {MANT_WIDTH{1'b0}}};
            end else if (exp_rounded < MIN_EXP) begin
                // Underflow
                result <= {sign_product_reg2, {EXP_WIDTH+MANT_WIDTH{1'b0}}};
            end else begin
                // Normal Range
                result <= {sign_product_reg2, exp_rounded[EXP_WIDTH-1:0], mantissa_rounded};
            end
        end
    end
end

// Pipeline valid signal stages
reg [LATENCY-1:0] valid_pipe;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_pipe <= 0;
    end else begin
        valid_pipe <= {valid_pipe[LATENCY-2:0], valid_in};
    end
end

endmodule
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

    // Parameters and constants
    localparam EXP_WIDTH = 8;
    localparam MANT_WIDTH = 23;
    localparam TOTAL_WIDTH = 32;
    localparam BIAS = (1 << (EXP_WIDTH - 1)) - 1;
    localparam MAX_EXP = (1 << EXP_WIDTH) - 1;
    localparam MIN_EXP = 1;
    localparam CANONICAL_NAN = {1'b0, MAX_EXP, 1'b1, {MANT_WIDTH-1{1'b0}}};
    localparam ZERO_EXP_MANT = {31'b0};

    // Pipeline registers for each stage
    reg [31:0] pipe_a [0:LATENCY-1];
    reg [31:0] pipe_b [0:LATENCY-1];
    reg [EXP_WIDTH-1:0] exp_a, exp_b;
    reg [MANT_WIDTH:0] mant_a, mant_b;
    reg [MANT_WIDTH*2+1:0] product;
    reg [EXP_WIDTH+1:0] exp; // Fix: Increase bit width to handle overflow
    reg sign;

    // Valid pipeline
    reg valid_pipe [0:LATENCY-1];

    // Fix: Initialize and reset pipeline registers
    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < LATENCY; i = i + 1) begin
                pipe_a[i] <= 0;
                pipe_b[i] <= 0;
                valid_pipe[i] <= 0;
            end
        end else begin
            // Fix: Ensure that valid signals are shifted correctly through pipeline
            valid_pipe[0] <= valid_in;
            for (i = 1; i < LATENCY; i = i + 1) begin
                valid_pipe[i] <= valid_pipe[i-1];
                pipe_a[i] <= pipe_a[i-1];
                pipe_b[i] <= pipe_b[i-1];
            end
        end
    end

    // Stage 1: Input Unpacking
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            exp_a <= 0;
            exp_b <= 0;
            mant_a <= 0;
            mant_b <= 0;
            sign <= 0;
        end else if (valid_pipe[0]) begin
            exp_a <= pipe_a[0][30:23];
            exp_b <= pipe_b[0][30:23];
            sign <= pipe_a[0][31] ^ pipe_b[0][31];

            // Normalize fractions with implicit 1 for normal numbers
            mant_a <= (exp_a == 0) ? {1'b0, pipe_a[0][22:0]} : {1'b1, pipe_a[0][22:0]};
            mant_b <= (exp_b == 0) ? {1'b0, pipe_b[0][22:0]} : {1'b1, pipe_b[0][22:0]};
        end
    end

    // Stage 2: Exponent Calculation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            exp <= 0;
        end else if (valid_pipe[1]) begin
            // Fix: Correct exponent calculation and handle overflow
            if (exp_a == 0 || exp_b == 0) begin
                exp <= MIN_EXP + MIN_EXP - BIAS;
            end else begin
                exp <= exp_a + exp_b - BIAS;
            end
        end
    end

    // Stage 3: Mantissa Multiplication
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            product <= 0;
        end else if (valid_pipe[2]) begin
            product <= mant_a * mant_b;
        end
    end

    // Stage 4: Normalization and Overflow Handling
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            exp <= 0;
        end else if (valid_pipe[3]) begin
            // Fix: Adjust exp to handle normalization and prevent overflow
            if (product[47]) begin
                exp <= exp + 1;
            end
        end
    end

    // Stage 5: Rounding and Special Cases Handling
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result <= 0;
            valid_out <= 0;
        end else if (valid_pipe[4]) begin
            // Fix: Properly handle rounding and special cases
            if (exp_a == MAX_EXP || exp_b == MAX_EXP) begin
                if (pipe_a[4][22:0] != 0 || pipe_b[4][22:0] != 0) begin
                    result <= CANONICAL_NAN;
                end else begin
                    result <= {sign, MAX_EXP, {MANT_WIDTH{1'b0}}};
                end
            end else if (exp >= MAX_EXP) begin
                result <= {sign, MAX_EXP, {MANT_WIDTH{1'b0}}};
            end else if (exp <= MIN_EXP) begin
                result <= {sign, ZERO_EXP_MANT};
            end else begin
                // Implement rounding to nearest even
                if (product[23]) begin
                    result <= {sign, exp[EXP_WIDTH-1:0], product[46:24] + 1'b1};
                end else begin
                    result <= {sign, exp[EXP_WIDTH-1:0], product[46:24]};
                end
            end
            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end

endmodule
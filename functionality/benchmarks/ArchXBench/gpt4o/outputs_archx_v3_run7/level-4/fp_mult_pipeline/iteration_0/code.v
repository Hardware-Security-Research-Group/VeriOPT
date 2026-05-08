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
    reg [EXP_WIDTH-1:0] exp;

    // Valid pipeline
    reg valid_pipe [0:LATENCY-1];

    // Stage 1: Input Unpacking
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pipe_a[0] <= 0;
            pipe_b[0] <= 0;
            valid_pipe[0] <= 0;
        end else if (valid_in) begin
            pipe_a[0] <= a;
            pipe_b[0] <= b;
            valid_pipe[0] <= 1;
        end
    end

    // Unpack inputs into sign, exponent and mantissa
    wire sign_a = a[31];
    wire sign_b = b[31];
    wire [EXP_WIDTH-1:0] unpacked_exp_a = a[30:23];
    wire [EXP_WIDTH-1:0] unpacked_exp_b = b[30:23];
    wire [MANT_WIDTH-1:0] frac_a = a[22:0];
    wire [MANT_WIDTH-1:0] frac_b = b[22:0];

    // Stage 2: Exponent Calculation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            exp_a <= 0;
            exp_b <= 0;
            mant_a <= 0;
            mant_b <= 0;
        end else if (valid_pipe[0]) begin
            exp_a <= unpacked_exp_a;
            exp_b <= unpacked_exp_b;

            // Normalize fractions with implicit 1 for normal numbers
            if (unpacked_exp_a == 0) 
                mant_a <= {1'b0, frac_a};
            else 
                mant_a <= {1'b1, frac_a};

            if (unpacked_exp_b == 0) 
                mant_b <= {1'b0, frac_b};
            else 
                mant_b <= {1'b1, frac_b};
        end
    end

    // Stage 3: Mantissa Multiplication
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            product <= 0;
        end else if (valid_pipe[1]) begin
            product <= mant_a * mant_b;
        end
    end

    // Stage 4: Normalization
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            exp <= 0;
        end else if (valid_pipe[2]) begin
            if (product[47] == 1) begin
                exp <= exp_a + exp_b - BIAS + 1;
            end else begin
                exp <= exp_a + exp_b - BIAS;
            end
        end
    end

    // Stage 5: Special Cases Handling and Output Packing
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result <= 0;
            valid_out <= 0;
        end else if (valid_pipe[3]) begin
            // Handle special cases and pack the result
            if (unpacked_exp_a == MAX_EXP || unpacked_exp_b == MAX_EXP) begin
                if (frac_a != 0 || frac_b != 0) begin
                    result <= CANONICAL_NAN;
                end else begin
                    result <= {sign_a ^ sign_b, MAX_EXP, {MANT_WIDTH{1'b0}}};
                end
            end else if (exp >= MAX_EXP) begin
                result <= {sign_a ^ sign_b, MAX_EXP, {MANT_WIDTH{1'b0}}};
            end else if (exp < MIN_EXP) begin
                result <= {sign_a ^ sign_b, ZERO_EXP_MANT};
            end else begin
                result <= {sign_a ^ sign_b, exp, product[46:24]};
            end
            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end

    // Pipeline the valid signal
    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < LATENCY; i = i + 1) begin
                valid_pipe[i] <= 0;
            end
        end else begin
            for (i = 1; i < LATENCY; i = i + 1) begin
                valid_pipe[i] <= valid_pipe[i-1];
            end
        end
    end

endmodule
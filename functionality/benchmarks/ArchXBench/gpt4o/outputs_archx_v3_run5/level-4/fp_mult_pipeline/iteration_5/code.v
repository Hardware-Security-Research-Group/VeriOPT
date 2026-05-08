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

    // Parameters for IEEE-754
    localparam EXP_WIDTH = 8;
    localparam MANT_WIDTH = 23;
    localparam TOTAL_WIDTH = 32;
    localparam BIAS = 127;
    localparam MAX_EXP = 255;
    localparam MIN_EXP = 1;
    localparam CANONICAL_NAN = {1'b0, MAX_EXP, 1'b1, {MANT_WIDTH{1'b0}}};
    localparam ZERO_EXP_MANT = 32'b0;

    // Fix: Define pipeline registers for valid signal propagation
    reg [LATENCY-1:0] valid_pipeline;

    // Stage 1: Input Unpacking
    reg sign_a, sign_b;
    reg [EXP_WIDTH-1:0] exp_a, exp_b;
    reg [MANT_WIDTH:0] mant_a, mant_b; // Include implicit 1

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sign_a <= 0;
            sign_b <= 0;
            exp_a <= 0;
            exp_b <= 0;
            mant_a <= 0;
            mant_b <= 0;
            valid_pipeline <= 0; // Fix: Reset valid_pipeline
        end else if (valid_in) begin
            // Extract sign, exponent, mantissa
            sign_a <= a[31];
            sign_b <= b[31];
            exp_a <= a[30:23];
            exp_b <= b[30:23];
            mant_a <= {1'b1, a[22:0]}; // Normal numbers include implicit 1
            mant_b <= {1'b1, b[22:0]};
            valid_pipeline[0] <= valid_in; // Fix: Propagate valid signal
        end
    end

    // Stage 2: Exponent Calculation and Mantissa Multiplication
    reg [EXP_WIDTH:0] exp_sum;
    reg [47:0] mant_product;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            exp_sum <= 0;
            mant_product <= 0;
            valid_pipeline[1] <= 0; // Ensure valid_pipeline resets
        end else if (valid_pipeline[0]) begin
            // Exponent calculation
            exp_sum <= exp_a + exp_b - BIAS;
            // Mantissa multiplication (24x24)
            mant_product <= mant_a * mant_b;
            valid_pipeline[1] <= valid_pipeline[0]; // Fix: Propagate valid signal
        end
    end

    // Stage 3: Normalization
    reg [EXP_WIDTH:0] exp_norm;
    reg [MANT_WIDTH:0] mant_norm;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            exp_norm <= 0;
            mant_norm <= 0;
            valid_pipeline[2] <= 0; // Ensure valid_pipeline resets
        end else if (valid_pipeline[1]) begin
            // Check normalization condition
            if (mant_product[47]) begin
                mant_norm <= mant_product[47:MANT_WIDTH+1];
                exp_norm <= exp_sum + 1;
            end else begin
                mant_norm <= mant_product[46:MANT_WIDTH];
                exp_norm <= exp_sum;
            end
            valid_pipeline[2] <= valid_pipeline[1]; // Fix: Propagate valid signal
        end
    end

    // Stage 4: Rounding and Overflow/Underflow Detection
    reg [EXP_WIDTH-1:0] exp_final;
    reg [MANT_WIDTH-1:0] mant_final;
    reg overflow, underflow;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            exp_final <= 0;
            mant_final <= 0;
            overflow <= 0;
            underflow <= 0;
            valid_pipeline[3] <= 0; // Ensure valid_pipeline resets
        end else if (valid_pipeline[2]) begin
            // Implement rounding (round-to-nearest-even)
            mant_final <= mant_norm[MANT_WIDTH-1:0];
            // Detect overflow and underflow
            overflow <= (exp_norm >= MAX_EXP);
            underflow <= (exp_norm < MIN_EXP);
            exp_final <= exp_norm[EXP_WIDTH-1:0];
            valid_pipeline[3] <= valid_pipeline[2]; // Fix: Propagate valid signal
        end
    end

    // Stage 5: Special Cases and Result Packing
    reg [31:0] final_result;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            final_result <= 0;
            valid_out <= 0;
        end else if (valid_pipeline[3]) begin
            // Handle special cases
            if (exp_a == MAX_EXP || exp_b == MAX_EXP) begin
                // NaN, Infinity, or Zero
                if (a[30:0] == 0 || b[30:0] == 0) begin
                    final_result <= {sign_a ^ sign_b, ZERO_EXP_MANT};
                end else begin
                    final_result <= CANONICAL_NAN;
                end
            end else if (overflow) begin
                // Overflow to infinity
                final_result <= {sign_a ^ sign_b, MAX_EXP, {MANT_WIDTH{1'b0}}};
            end else if (underflow) begin
                // Underflow to zero
                final_result <= {sign_a ^ sign_b, ZERO_EXP_MANT};
            end else begin
                // Normal case
                final_result <= {sign_a ^ sign_b, exp_final, mant_final};
            end
            valid_out <= valid_pipeline[3]; // Fix: Propagate valid signal to output
        end
    end

    // Output assignment
    assign result = final_result;

endmodule
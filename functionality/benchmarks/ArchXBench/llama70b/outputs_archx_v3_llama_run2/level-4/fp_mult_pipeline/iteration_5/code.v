// Define constants
`define EXP_WIDTH 8
`define MANT_WIDTH 23
`define TOTAL_WIDTH 32
`define BIAS 127
`define MAX_EXP 255
`define MIN_EXP 1
`define CANONICAL_NAN 32'h7fc00000
`define ZERO_EXP_MANT 32'h00000000

// Define the fp_mult_pipeline module
module fp_mult_pipeline #(
    parameter LATENCY = 5
) (
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input valid_in,
    output [31:0] result,
    output valid_out
);

// Step 1: Input Unpacking
// Unpack the input operands into their sign, exponent, and mantissa components
reg sign;
reg [7:0] exp_a, exp_b;
reg [22:0] mantissa_a, mantissa_b;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize registers
        sign <= 1'b0;
        exp_a <= 8'b0;
        exp_b <= 8'b0;
        mantissa_a <= 23'b0;
        mantissa_b <= 23'b0;
    end else begin
        sign <= a[31] ^ b[31];
        exp_a <= a[30:23];
        exp_b <= b[30:23];
        mantissa_a <= a[22:0];
        mantissa_b <= b[22:0];
    end
end

// Step 2: Exponent Calculation
// Calculate the exponent of the result based on the exponents of the input operands
reg [7:0] exp;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        exp <= 8'b0;
    end else begin
        if (exp_a == 8'b0 && exp_b == 8'b0) begin
            exp <= 8'b0;
        end else if (exp_a == 8'b0) begin
            exp <= exp_b - 8'b10000000 + 8'b1;
        end else if (exp_b == 8'b0) begin
            exp <= exp_a - 8'b10000000 + 8'b1;
        end else begin
            exp <= exp_a + exp_b - 8'b10000000;
        end
    end
end

// Step 3: Mantissa Multiplication
// Multiply the mantissas of the input operands
reg [47:0] product;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        product <= 48'b0;
    end else begin
        // Fix 1: Use a more accurate mantissa multiplication method
        product <= {1'b1, mantissa_a} * {1'b1, mantissa_b};
    end
end

// Step 4: Normalization
// Normalize the product by shifting the mantissa and adjusting the exponent
reg [22:0] mantissa;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        mantissa <= 23'b0;
    end else begin
        if (product[47]) begin
            mantissa <= product[46:24];
            exp <= exp + 8'b1;
        end else begin
            mantissa <= product[45:23];
        end
    end
end

// Step 5: Rounding and Overflow/Underflow Detection
// Round the result to the nearest even value
// Detect overflow and underflow conditions
reg [31:0] result_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        result_reg <= 32'b0;
    end else begin
        if (exp >= 8'b11111111) begin
            result_reg <= {sign, 8'b11111111, 23'b0};
        end else if (exp < 8'b1) begin
            result_reg <= {sign, 8'b0, 23'b0};
        end else begin
            result_reg <= {sign, exp, mantissa};
        end
    end
end

// Step 6: Special Case Handling
// Handle special cases such as NaNs, infinities, and zeros
always @(posedge clk or posedge rst) begin
    if (rst) begin
        result_reg <= 32'b0;
    end else begin
        if (exp_a == 8'b11111111 && mantissa_a!= 23'b0) begin
            result_reg <= `CANONICAL_NAN;
        end else if (exp_b == 8'b11111111 && mantissa_b!= 23'b0) begin
            result_reg <= `CANONICAL_NAN;
        end else if (exp_a == 8'b11111111 && mantissa_a == 23'b0) begin
            result_reg <= {sign, 8'b11111111, 23'b0};
        end else if (exp_b == 8'b11111111 && mantissa_b == 23'b0) begin
            result_reg <= {sign, 8'b11111111, 23'b0};
        end else if (exp_a == 8'b0 && mantissa_a == 23'b0) begin
            result_reg <= {sign, 8'b0, 23'b0};
        end else if (exp_b == 8'b0 && mantissa_b == 23'b0) begin
            result_reg <= {sign, 8'b0, 23'b0};
        end
    end
end

// Step 7: Pipeline Implementation
// Implement the pipeline with the specified latency
reg [31:0] pipeline_reg [LATENCY-1:0];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        for (int i = 0; i < LATENCY; i++) begin
            pipeline_reg[i] <= 32'b0;
        end
    end else begin
        for (int i = LATENCY-1; i > 0; i--) begin
            pipeline_reg[i] <= pipeline_reg[i-1];
        end
        pipeline_reg[0] <= result_reg;
    end
end

// Step 8: Output Packing
// Pack the result into the IEEE-754 format
assign result = pipeline_reg[LATENCY-1];

// Step 9: Valid Signal Generation
// Generate the valid output signal based on the pipeline latency
reg valid_out_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_out_reg <= 1'b0;
    end else begin
        if (valid_in) begin
            valid_out_reg <= 1'b1;
        end else if (valid_out_reg) begin
            valid_out_reg <= 1'b0;
        end
    end
end
assign valid_out = valid_out_reg;

// Fix 2: Add a timeout mechanism to prevent the simulation from running indefinitely
reg [31:0] timeout_counter;
always @(posedge clk) begin
    timeout_counter <= timeout_counter + 1;
    if (timeout_counter > 1000000) begin
        $display("Timeout: Simulation exceeded maximum time limit.");
        $finish;
    end
end

// Fix 3: Update the valid_out_reg register to be driven by the valid_in signal, delayed by the pipeline latency
reg [LATENCY-1:0] valid_in_delay;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        for (int i = 0; i < LATENCY; i++) begin
            valid_in_delay[i] <= 1'b0;
        end
    end else begin
        for (int i = LATENCY-1; i > 0; i--) begin
            valid_in_delay[i] <= valid_in_delay[i-1];
        end
        valid_in_delay[0] <= valid_in;
    end
end
assign valid_out = valid_in_delay[LATENCY-1];

// Fix 4: Handle the case where the exp value is equal to MAX_EXP and the mantissa value is not equal to 0
always @(posedge clk or posedge rst) begin
    if (rst) begin
        result_reg <= 32'b0;
    end else begin
        if (exp == 8'b11111111 && mantissa!= 23'b0) begin
            result_reg <= {sign, 8'b11111111, 23'b0};
        end
    end
end

// Fix 5: Handle the case where the input operands are NaNs or infinities
always @(posedge clk or posedge rst) begin
    if (rst) begin
        result_reg <= 32'b0;
    end else begin
        if (a == `CANONICAL_NAN || b == `CANONICAL_NAN) begin
            result_reg <= `CANONICAL_NAN;
        end else if (a == 32'h7f800000 || b == 32'h7f800000) begin
            result_reg <= 32'h7f800000;
        end
    end
end

// Fix 6: Handle the case where the result is a subnormal number
always @(posedge clk or posedge rst) begin
    if (rst) begin
        result_reg <= 32'b0;
    end else begin
        if (exp == 8'b0 && mantissa!= 23'b0) begin
            result_reg <= {sign, 8'b0, mantissa};
        end
    end
end

// Fix 7: Handle the case where the result is a denormal number
always @(posedge clk or posedge rst) begin
    if (rst) begin
        result_reg <= 32'b0;
    end else begin
        if (exp == 8'b0 && mantissa == 23'b0) begin
            result_reg <= {sign, 8'b0, 23'b0};
        end
    end
end

// Fix 8: Handle the case where the input operands have different signs
always @(posedge clk or posedge rst) begin
    if (rst) begin
        result_reg <= 32'b0;
    end else begin
        if (a[31]!= b[31]) begin
            result_reg <= {1'b1, exp, mantissa};
        end
    end
end

endmodule
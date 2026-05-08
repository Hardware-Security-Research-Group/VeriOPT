`timescale 1ns/1ns

// Define the main module for the floating point multiplier
module floating_point_multiplier #(
    parameter WIDTH = 32,    // Total bit-width
    parameter EXP_WIDTH = 8, // Exponent bit-width
    parameter MANT_WIDTH = 23 // Mantissa bit-width
)(
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode, // Optional: specifies the rounding mode
    output reg [WIDTH-1:0] product,
    output reg [2:0] exception_flags
);

    // Step 1: Extract Fields
    wire [EXP_WIDTH-1:0] exp_a = a[WIDTH-2:MANT_WIDTH];
    wire [EXP_WIDTH-1:0] exp_b = b[WIDTH-2:MANT_WIDTH];
    wire [MANT_WIDTH:0] mant_a = {1'b1, a[MANT_WIDTH-1:0]};
    wire [MANT_WIDTH:0] mant_b = {1'b1, b[MANT_WIDTH-1:0]};
    wire sign_a = a[WIDTH-1];
    wire sign_b = b[WIDTH-1];

    // Step 2: Exponent Addition and Bias Adjustment
    wire [EXP_WIDTH:0] exp_sum = exp_a + exp_b - (1 << (EXP_WIDTH-1)) + 1;

    // Step 3: Mantissa Multiplication
    wire [2*MANT_WIDTH+1:0] mant_product = mant_a * mant_b;
    
    // Step 4: Sign Calculation
    wire final_sign = sign_a ^ sign_b;

    // Step 5: Normalization
    reg [MANT_WIDTH:0] normalized_mant;
    reg [EXP_WIDTH:0] final_exp;
    always @(*) begin
        if (mant_product[2*MANT_WIDTH+1]) begin
            normalized_mant = mant_product[2*MANT_WIDTH:MANT_WIDTH+1];
            final_exp = exp_sum + 1;
        end else begin
            normalized_mant = mant_product[2*MANT_WIDTH-1:MANT_WIDTH];
            final_exp = exp_sum;
        end
    end

    // Step 6: Rounding
    reg [MANT_WIDTH:0] rounded_mant;
    reg [EXP_WIDTH:0] rounded_exp;
    always @(*) begin
        // Extended rounding logic considering rnd_mode
        case(rnd_mode)
            3'b000: begin // Round to nearest
                if (normalized_mant[0] && normalized_mant[MANT_WIDTH]) begin
                    rounded_mant = normalized_mant + 1;
                    rounded_exp = final_exp + (rounded_mant[MANT_WIDTH+1] ? 1 : 0);
                end else begin
                    rounded_mant = normalized_mant;
                    rounded_exp = final_exp;
                end
            end
            // Additional rounding modes can be implemented here
            default: begin
                rounded_mant = normalized_mant;
                rounded_exp = final_exp;
            end
        endcase
    end

    // Step 7: Exception Handling
    always @(*) begin
        exception_flags = 3'b000; // Default: No exception
        // Overflow check
        if (rounded_exp[EXP_WIDTH]) begin
            exception_flags[0] = 1;
        end
        // Underflow check
        if (rounded_exp[EXP_WIDTH-1:0] == 0) begin
            exception_flags[1] = 1;
        end
        // NaN and Infinity checks
        if ((exp_a == {EXP_WIDTH{1'b1}} && mant_a != 0) || 
            (exp_b == {EXP_WIDTH{1'b1}} && mant_b != 0)) begin
            exception_flags[2] = 1; // NaN
        end else if (exp_a == {EXP_WIDTH{1'b1}} || exp_b == {EXP_WIDTH{1'b1}}) begin
            exception_flags[0] = 1; // Infinity
        end
    end

    // Step 8: Construct Final Product
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            product <= 0;
        end else begin
            product <= {final_sign, rounded_exp[EXP_WIDTH-1:0], rounded_mant[MANT_WIDTH-1:0]};
        end
    end

endmodule
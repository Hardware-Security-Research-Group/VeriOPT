// Define the floating point multiplier module
module floating_point_multiplier #(
  parameter EXP_WIDTH = 8,      // Width of the exponent
  parameter MANT_WIDTH = 23,    // Width of the significand (mantissa)
  parameter WIDTH = 1 + EXP_WIDTH + MANT_WIDTH // Total width of the floating point number
)(
  input clk,                    // Clock signal
  input rst,                    // Reset signal
  input [WIDTH-1:0] a,          // First floating point operand
  input [WIDTH-1:0] b,          // Second floating point operand
  input [2:0] rnd_mode,         // Rounding mode control signal (optional)
  output reg [WIDTH-1:0] product, // Floating point multiplication result
  output reg [2:0] exception_flags // Exception flags output
);

  // Parameters for handling special numbers
  localparam BIAS = (1 << (EXP_WIDTH - 1)) - 1; // Exponent bias
  localparam EXP_MAX = (1 << EXP_WIDTH) - 1;    // Maximum exponent value
  localparam MANT_MAX = (1 << MANT_WIDTH) - 1;  // Maximum mantissa value

  // Registers and wires for internal computation
  reg [EXP_WIDTH-1:0] exp_a, exp_b;      // Exponents of operands
  reg [MANT_WIDTH:0] mant_a, mant_b;     // Significands of operands, with leading 1
  reg sign_a, sign_b;                    // Sign bits of operands
  reg [EXP_WIDTH:0] product_exp;         // Exponent of the product
  reg [2*MANT_WIDTH+1:0] product_mant;   // Significand of the product
  reg product_sign;                      // Sign bit of the product

  // Step 1: Parse Input Operands
  always @(*) begin
    sign_a = a[WIDTH-1];
    exp_a = a[WIDTH-2:MANT_WIDTH];
    mant_a = {1'b1, a[MANT_WIDTH-1:0]};  // Implicit leading 1

    sign_b = b[WIDTH-1];
    exp_b = b[WIDTH-2:MANT_WIDTH];
    mant_b = {1'b1, b[MANT_WIDTH-1:0]};  // Implicit leading 1
  end

  // Step 2: Handle Special Cases
  always @(*) begin
    if ((exp_a == EXP_MAX && mant_a != 0) || (exp_b == EXP_MAX && mant_b != 0)) begin
      // NaN case
      product = {1'b1, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // NaN representation
      exception_flags = 3'b001; // Set invalid operation flag
    end else if (exp_a == EXP_MAX || exp_b == EXP_MAX) begin
      // Infinity case
      product = {sign_a ^ sign_b, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // Infinity representation
      exception_flags = 3'b010; // Set overflow flag
    end else if ((exp_a == 0 && mant_a == 0) || (exp_b == 0 && mant_b == 0)) begin
      // Zero case
      product = {sign_a ^ sign_b, {EXP_WIDTH{1'b0}}, {MANT_WIDTH{1'b0}}}; // Zero representation
      exception_flags = 3'b100; // Underflow flag for zero
    end else begin
      // Step 3: Multiply Significands
      product_mant = mant_a * mant_b;
      product_sign = sign_a ^ sign_b;
      
      // Step 4: Add Exponents
      product_exp = exp_a + exp_b - BIAS;

      // Step 5: Normalize the Product
      if (product_mant[MANT_WIDTH*2+1]) begin
        product_mant = product_mant >> 1;
        product_exp = product_exp + 1;
      end

      // Step 6: Apply Rounding
      case (rnd_mode)
        3'b000: begin // Round to nearest
          if (product_mant[0]) begin
            product_mant = product_mant + 1;
          end
        end
        3'b001: begin // Round toward zero
          // No action needed for toward zero
        end
        3'b010: begin // Round toward positive infinity
          if (!product_sign && product_mant[0]) begin
            product_mant = product_mant + 1;
          end
        end
        3'b011: begin // Round toward negative infinity
          if (product_sign && product_mant[0]) begin
            product_mant = product_mant + 1;
          end
        end
        default: begin
          // Default rounding mode (could implement others)
        end
      endcase

      // Step 7: Assemble the Output
      if (product_exp >= EXP_MAX) begin
        // Overflow case
        product = {product_sign, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // Infinity representation
        exception_flags = 3'b010; // Overflow flag
      end else if (product_exp <= 0) begin
        // Underflow case
        product = {product_sign, {EXP_WIDTH{1'b0}}, {MANT_WIDTH{1'b0}}}; // Zero representation
        exception_flags = 3'b100; // Underflow flag
      end else begin
        product = {product_sign, product_exp[EXP_WIDTH-1:0], product_mant[MANT_WIDTH:1]};
        exception_flags = 3'b000; // No exception
      end
    end
  end

endmodule
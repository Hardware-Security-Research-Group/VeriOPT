// Approximate Lower-Part OR Adder (LOA)
// Module Name: approx_loa
// This module implements an approximate adder by dividing the input operands
// into an approximate lower part and an accurate upper part.

module approx_loa #(
    parameter WIDTH = 16,       // Total bit width of the operands
    parameter APPROX_WIDTH = 8  // Number of LSBs to approximate using OR
) (
    input [WIDTH-1:0] a,        // Operand A
    input [WIDTH-1:0] b,        // Operand B
    output [WIDTH-1:0] sum      // Approximate sum output
);

    // Step 2: Compute Approximate Lower K Bits
    // Declare a wire for the approximate sum of the lower part
    wire [APPROX_WIDTH-1:0] sum_approx;
    genvar i; // Variable for generate loop
    generate
        for (i = 0; i < APPROX_WIDTH; i = i + 1) begin : gen_approx
            // Compute the approximate sum using OR for each bit in the lower part
            assign sum_approx[i] = a[i] | b[i];
        end
    endgenerate

    // Step 3: Compute Accurate Upper (N-K) Bits
    // Declare wires for the accurate sum and carry
    wire [WIDTH-APPROX_WIDTH-1:0] sum_accurate;
    wire carry_in, carry_out; 

    // Initialize carry to zero as there's no carry from the lower part
    assign carry_in = 0;

    // Accurate addition of upper bits using ripple carry adder
    genvar j; // Variable for generate loop
    generate
        for (j = 0; j < (WIDTH - APPROX_WIDTH); j = j + 1) begin : gen_accurate
            // Compute the accurate sum and carry for each bit in the upper part
            wire a_bit = a[j + APPROX_WIDTH];
            wire b_bit = b[j + APPROX_WIDTH];
            // Fix: Proper carry logic using ternary operator for first bit
            wire sum_bit = a_bit ^ b_bit ^ (j == 0 ? carry_in : carry_out);
            assign sum_accurate[j] = sum_bit;
            // Fix: Correct carry propagation logic
            wire new_carry_out = (a_bit & b_bit) | ((a_bit ^ b_bit) & (j == 0 ? carry_in : carry_out));
            assign carry_out = new_carry_out;
        end
    endgenerate

    // Step 4: Concatenate Results
    // Concatenate approximate lower bits and accurate upper bits
    assign sum = {sum_accurate, sum_approx};

endmodule
// Define the top-level module for the approximate lower-part OR adder
// This module implements an approximate adder where the lower PART is calculated using OR logic.
module approx_loa #(
    parameter WIDTH = 16,           // Total bit width of the operands
    parameter APPROX_WIDTH = 8      // Number of lower bits to be approximated using OR logic
) (
    input [WIDTH-1:0] a,            // Operand A
    input [WIDTH-1:0] b,            // Operand B
    output [WIDTH-1:0] sum          // Approximate sum output
);

    // Step 2: Define internal signals
    // Signals to hold the results of the lower-part OR operation
    wire [APPROX_WIDTH-1:0] lower_sum;
    // Signals to hold the results of the upper-part accurate addition
    wire [WIDTH-APPROX_WIDTH-1:0] upper_sum;
    // Carry signal for upper part addition
    wire carry_out;

    // Step 3: Lower Part OR Operation
    // Compute the lower K bits using bitwise OR
    // This part of the addition is approximate and may introduce errors.
    assign lower_sum = a[APPROX_WIDTH-1:0] | b[APPROX_WIDTH-1:0];

    // Step 4: Upper Part Accurate Addition
    // Implement a ripple carry adder for the upper N-K bits
    // Starting carry-in is 0 as there's no carry from the lower part
    ripple_carry_adder #(
        .WIDTH(WIDTH-APPROX_WIDTH)
    ) upper_adder (
        .a(a[WIDTH-1:APPROX_WIDTH]),
        .b(b[WIDTH-1:APPROX_WIDTH]),
        .carry_in(1'b0),
        .sum(upper_sum),
        .carry_out(carry_out)
    );

    // Step 5: Combine Results
    // Concatenate the results of the lower and upper parts to form the final sum
    assign sum = {upper_sum, lower_sum};

endmodule

// Helper module: Ripple Carry Adder for upper part accurate addition
// This module handles the precise addition of the upper bits.
module ripple_carry_adder #(
    parameter WIDTH = 8 // Width of the adder
) (
    input [WIDTH-1:0] a,           // Operand A for upper part
    input [WIDTH-1:0] b,           // Operand B for upper part
    input carry_in,                // Initial carry-in (0 for upper addition)
    output [WIDTH-1:0] sum,        // Sum for the upper part
    output carry_out               // Final carry-out
);
    // Internal carry signals
    wire [WIDTH:0] carry;
    assign carry[0] = carry_in;

    // Generate full adders for each bit in the upper part
    genvar i;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin : full_adder
            full_adder fa (
                .a(a[i]),
                .b(b[i]),
                .carry_in(carry[i]),
                .sum(sum[i]),
                .carry_out(carry[i+1])
            );
        end
    endgenerate

    // Connect the final carry out
    assign carry_out = carry[WIDTH];
endmodule

// Helper module: Full Adder for bit-wise addition
// This module performs bit-wise addition for each bit of the operands.
module full_adder(
    input a,          // Single bit input A
    input b,          // Single bit input B
    input carry_in,   // Carry input
    output sum,       // Single bit sum output
    output carry_out  // Carry output
);
    assign sum = a ^ b ^ carry_in;             // Sum calculation
    assign carry_out = (a & b) | (carry_in & (a ^ b));  // Carry out calculation
endmodule
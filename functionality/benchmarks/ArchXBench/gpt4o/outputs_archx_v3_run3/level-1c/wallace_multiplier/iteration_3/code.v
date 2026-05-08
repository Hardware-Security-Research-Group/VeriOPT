module wallace_tree_mult #(
    parameter WIDTH = 8  // Operand bit width (default: 8)
) (
    input [WIDTH-1:0] A,  // Operand A
    input [WIDTH-1:0] B,  // Operand B
    output [2*WIDTH-1:0] Y  // Product output
);

    // Step 1: Partial Product Generation
    // Generate partial products for each bit of the multiplicand and multiplier
    wire [WIDTH-1:0] partial_products[WIDTH-1:0];
    genvar i, j;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin : PP_GEN
            for (j = 0; j < WIDTH; j = j + 1) begin : BIT_GEN
                assign partial_products[i][j] = A[i] & B[j];
            end
        end
    endgenerate

    // Step 2: Reduction using Carry-Save Adders (CSA)
    // Group partial products into columns and reduce them using full and half adders
    reg [2*WIDTH-1:0] sum[WIDTH:0];  // Sum of each CSA stage
    reg [2*WIDTH-1:0] carry[WIDTH:0];  // Carry of each CSA stage

    initial begin
        // Fix: Initialize the sum and carry arrays to zero
        integer k;
        for (k = 0; k <= WIDTH; k = k + 1) begin
            sum[k] = 0;
            carry[k] = 0;
        end
    end

    // Apply layers of CSAs to reduce the number of rows
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin : CSA_LEVEL
            for (j = 0; j < WIDTH + i; j = j + 1) begin : CSA_ADD
                if (j < i) begin
                    // Fix: Handle the case where there are not enough partial products
                    assign sum[i+1][j] = sum[i][j];
                    assign carry[i+1][j] = carry[i][j];
                end else begin
                    // Fix: Correct the indexing for partial products
                    if (j-i < WIDTH) begin
                        full_adder FA (
                            .a(sum[i][j]),
                            .b(carry[i][j]),
                            .c(partial_products[j-i][i]),
                            .sum(sum[i+1][j]),
                            .carry(carry[i+1][j+1])
                        );
                    end else begin
                        // Handle any remaining bits
                        assign sum[i+1][j] = sum[i][j];
                        assign carry[i+1][j] = carry[i][j];
                    end
                end
            end
        end
    endgenerate

    // Step 3: Final Addition using Carry-Propagate Adder (CPA)
    // Use a ripple carry adder to sum the final two rows
    wire [2*WIDTH-1:0] final_sum;
    wire carry_out;
    ripple_carry_adder #(2*WIDTH) CPA (
        .a(sum[WIDTH]),
        .b(carry[WIDTH]),
        .cin(0),
        .sum(final_sum),
        .cout(carry_out)
    );

    // Assign the final product to the output
    assign Y = final_sum;

endmodule

// Full Adder Module
module full_adder (
    input a,    // First bit input
    input b,    // Second bit input
    input c,    // Third bit input (carry-in)
    output sum, // Sum output
    output carry // Carry output
);
    assign sum = a ^ b ^ c;
    assign carry = (a & b) | (b & c) | (c & a);
endmodule

// Ripple Carry Adder Module
module ripple_carry_adder #(parameter WIDTH = 8) (
    input [WIDTH-1:0] a,  // First operand
    input [WIDTH-1:0] b,  // Second operand
    input cin,            // Carry-in
    output [WIDTH-1:0] sum, // Sum output
    output cout           // Carry-out
);
    wire [WIDTH:0] carry;
    assign carry[0] = cin;

    genvar i;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin : RCA_GEN
            full_adder FA (
                .a(a[i]),
                .b(b[i]),
                .c(carry[i]),
                .sum(sum[i]),
                .carry(carry[i+1])
            );
        end
    endgenerate
    assign cout = carry[WIDTH];
endmodule
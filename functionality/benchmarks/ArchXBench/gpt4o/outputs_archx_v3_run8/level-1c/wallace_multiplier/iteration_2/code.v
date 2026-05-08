module wallace_tree_mult #(
    parameter WIDTH = 8
) (
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    output [2*WIDTH-1:0] Y
);

    // Step 1: Partial Product Generation
    // Generate WIDTH partial product rows, each WIDTH bits wide
    wire [WIDTH-1:0] partial_products [0:WIDTH-1];
    genvar i, j;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin : part_prod_gen
            for (j = 0; j < WIDTH; j = j + 1) begin : bit_gen
                assign partial_products[i][j] = A[j] & B[i];
            end
        end
    endgenerate

    // Step 2: Carry-Save Addition (CSA) Stages
    // Reduce partial products using layers of full adders (FAs) and half adders (HAs)
    wire [2*WIDTH-1:0] sum[0:WIDTH-2];  // Intermediate sum wires
    wire [2*WIDTH-1:0] carry[0:WIDTH-2]; // Intermediate carry wires

    // Fix: Correctly initialize and wire the CSA stages to reduce to two rows
    generate
        for (i = 0; i < WIDTH-1; i = i + 1) begin : csa_stage
            for (j = 0; j < 2*WIDTH-1; j = j + 1) begin : csa_bit_gen
                if (j < WIDTH) begin
                    if (i == 0) begin
                        // Initial layer uses the actual partial products
                        if (j == 0) begin
                            half_adder ha (
                                .a(partial_products[i][j]),
                                .b(partial_products[i+1][j]),
                                .sum(sum[i][j]),
                                .carry(carry[i][j+1])
                            );
                        end else begin
                            full_adder fa (
                                .a(partial_products[i][j]),
                                .b(partial_products[i+1][j]),
                                .cin(partial_products[i+2][j]),
                                .sum(sum[i][j]),
                                .carry(carry[i][j+1])
                            );
                        end
                    end else begin
                        // Subsequent layers use previous sums and carries
                        if (j == 0) begin
                            half_adder ha (
                                .a(sum[i-1][j]),
                                .b(carry[i-1][j]),
                                .sum(sum[i][j]),
                                .carry(carry[i][j+1])
                            );
                        end else begin
                            full_adder fa (
                                .a(sum[i-1][j]),
                                .b(carry[i-1][j]),
                                .cin(carry[i-1][j+1]),
                                .sum(sum[i][j]),
                                .carry(carry[i][j+1])
                            );
                        end
                    end
                end else begin
                    // Zero padding for bits outside of partial product range
                    assign sum[i][j] = 0;
                    assign carry[i][j+1] = 0;
                end
            end
        end
    endgenerate

    // Final stage: Combine last two rows of sums and carries
    // Fix: Ensure the final rows are correctly reduced
    wire [2*WIDTH-1:0] final_sum;
    wire [2*WIDTH-1:0] final_carry;

    assign final_sum = sum[WIDTH-2];
    assign final_carry = carry[WIDTH-2] << 1; // Shift carry left by one

    // Step 3: Carry-Propagate Adder (CPA)
    // Sum the last two rows of the reduced partial products
    // Fix: Ensure proper inputs to RCA
    ripple_carry_adder #(.WIDTH(2*WIDTH)) rca (
        .A(final_sum),
        .B(final_carry),
        .Cin(1'b0),
        .Sum(Y),
        .Cout()
    );

endmodule

// Helper module: Half Adder
module half_adder(
    input a,
    input b,
    output sum,
    output carry
);
    assign sum = a ^ b;
    assign carry = a & b;
endmodule

// Helper module: Full Adder
module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output carry
);
    assign sum = a ^ b ^ cin;
    assign carry = (a & b) | (a & cin) | (b & cin);
endmodule

// Helper module: Ripple Carry Adder
module ripple_carry_adder #(
    parameter WIDTH = 16
) (
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    input Cin,
    output [WIDTH-1:0] Sum,
    output Cout
);
    wire [WIDTH:0] carry;
    assign carry[0] = Cin;
    assign Cout = carry[WIDTH];

    genvar i;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin : rca_gen
            full_adder fa (
                .a(A[i]),
                .b(B[i]),
                .cin(carry[i]),
                .sum(Sum[i]),
                .carry(carry[i+1])
            );
        end
    endgenerate

endmodule
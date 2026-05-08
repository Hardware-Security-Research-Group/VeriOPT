module wallace_tree_mult #(parameter WIDTH = 8) (
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    output [2*WIDTH-1:0] Y
);

    // Step 1: Partial Product Generation
    // 1a. Create a matrix of partial products
    wire [WIDTH-1:0] partial_products[WIDTH-1:0];
    genvar i, j;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin : PARTIAL_PRODUCT_GEN
            for (j = 0; j < WIDTH; j = j + 1) begin : PARTIAL_PRODUCT
                assign partial_products[i][j] = A[i] & B[j];
            end
        end
    endgenerate

    // Step 2: Carry-Save Adder (CSA) Tree Construction
    // 2a. Organize partial products into columns and use FAs and HAs to reduce them
    reg [2*WIDTH-1:0] sum[WIDTH-1:0], carry[WIDTH-1:0];
    
    generate
        for (i = 0; i < 2*WIDTH-1; i = i + 1) begin : CSA_TREE
            // Column processing logic
            integer k;
            reg [WIDTH-1:0] column_bits;
            integer count = 0;
            always @* begin
                for (k = 0; k < WIDTH; k = k + 1) begin
                    if (i-k >= 0 && i-k < WIDTH) begin
                        column_bits[count] = partial_products[k][i-k];
                        count = count + 1;
                    end
                end
                // Use full adders and half adders to reduce column bits
                if (count == 1) begin
                    // Assign single bit to sum
                    sum[i][0] = column_bits[0];
                    carry[i][0] = 1'b0;
                end else if (count == 2) begin
                    // Correct instantiation of half adder
                    half_adder HA (
                        .a(column_bits[0]),
                        .b(column_bits[1]),
                        .sum(sum[i][0]),
                        .carry(carry[i][0])
                    );
                end else if (count > 2) begin
                    // Correct instantiation of full adder
                    full_adder FA (
                        .a(column_bits[0]),
                        .b(column_bits[1]),
                        .cin(column_bits[2]),
                        .sum(sum[i][0]),
                        .carry(carry[i][0])
                    );
                end
            end
        end
    endgenerate

    // Step 3: Final Carry-Propagate Adder (CPA)
    // 3a. Use a CPA to add the final two rows of reduced partial products
    wire [2*WIDTH-1:0] final_sum;
    wire [2*WIDTH-1:0] final_carry;

    // Connect the final two rows to a ripple carry adder
    ripple_carry_adder #(2*WIDTH) CPA (
        .a(sum[0]),  // Ensure correct connection
        .b(carry[0]),  // Ensure correct connection
        .sum(Y)
    );

endmodule

// Full Adder module
module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output carry
);
    assign sum = a ^ b ^ cin;
    assign carry = (a & b) | (b & cin) | (a & cin);
endmodule

// Half Adder module
module half_adder(
    input a,
    input b,
    output sum,
    output carry
);
    assign sum = a ^ b;
    assign carry = a & b;
endmodule

// Ripple Carry Adder module
module ripple_carry_adder #(parameter WIDTH = 16) (
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    output [WIDTH-1:0] sum
);
    wire [WIDTH:0] carry;
    assign carry[0] = 1'b0; // Initial carry is zero

    genvar i;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin : RIPPLE_ADDER
            full_adder FA (
                .a(a[i]),
                .b(b[i]),
                .cin(carry[i]),
                .sum(sum[i]),
                .carry(carry[i+1])
            );
        end
    endgenerate
endmodule
// Full Adder Module
module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    assign {cout, sum} = a + b + cin;
endmodule

// Half Adder Module
module half_adder(
    input a,
    input b,
    output sum,
    output cout
);
    assign sum = a ^ b;
    assign cout = a & b;
endmodule

// Ripple Carry Adder Module for final CPA
module ripple_carry_adder #(parameter WIDTH = 8)(
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    output [WIDTH:0] sum
);
    wire [WIDTH:0] carry;
    assign carry[0] = 1'b0; // Initial carry is 0
    
    genvar i;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin: rca
            full_adder fa (
                .a(a[i]),
                .b(b[i]),
                .cin(carry[i]),
                .sum(sum[i]),
                .cout(carry[i+1])
            );
        end
    endgenerate
    assign sum[WIDTH] = carry[WIDTH];
endmodule

// Wallace Tree Multiplier Module
module wallace_tree_mult #(
    parameter WIDTH = 8
) (
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    output [2*WIDTH-1:0] Y
);

    // Step 1: Partial Product Generation
    wire [WIDTH-1:0] partial_products [WIDTH-1:0];
    genvar i, j;
    
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin: gen_partial_products
            for (j = 0; j < WIDTH; j = j + 1) begin: gen_partial_product_bits
                assign partial_products[i][j] = A[j] & B[i];
            end
        end
    endgenerate

    // Step 2: Reduction of Partial Products Using Carry-Save Adders (CSAs)
    wire [2*WIDTH-1:0] sum [WIDTH-1:0];
    wire [2*WIDTH-1:0] carry [WIDTH-1:0];

    generate
        for (i = 0; i < WIDTH; i = i + 1) begin: reduction_stage
            for (j = 0; j < 2*WIDTH-1; j = j + 1) begin: column_reduction
                if (i == 0) begin
                    assign sum[i][j] = partial_products[i][j];
                    assign carry[i][j] = 0;
                end else begin
                    if (j < WIDTH) begin
                        // Apply full adder for three inputs
                        full_adder fa (
                            .a(partial_products[i][j]),
                            .b(sum[i-1][j]),
                            .cin(carry[i-1][j]),
                            .sum(sum[i][j]),
                            .cout(carry[i][j])
                        );
                    end else begin
                        // Handle carry propagation
                        assign sum[i][j] = carry[i-1][j];
                        assign carry[i][j] = 0;
                    end
                end
            end
        end
    endgenerate

    // Step 3: Final Summation Using a Carry-Propagate Adder (CPA)
    wire [2*WIDTH:0] final_sum;
    ripple_carry_adder #(2*WIDTH) rca (
        .a(sum[WIDTH-1]),
        .b(carry[WIDTH-1]),
        .sum(final_sum)
    );

    // Step 4: Output Assignment
    assign Y = final_sum[2*WIDTH-1:0]; // Final product

endmodule
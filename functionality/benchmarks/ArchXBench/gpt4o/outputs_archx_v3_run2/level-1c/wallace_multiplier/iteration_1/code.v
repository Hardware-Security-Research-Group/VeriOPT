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
    wire [WIDTH+WIDTH-1:0] sum [WIDTH+WIDTH-2:0];
    wire [WIDTH+WIDTH-1:0] carry [WIDTH+WIDTH-2:0];

    integer k, l;

    // Initialize the first row of sum and carry
    assign sum[0] = {partial_products[0], {WIDTH{1'b0}}};
    assign carry[0] = {WIDTH+WIDTH{1'b0}};

    // 2a: Use full adders and half adders for reduction
    always @(*) begin
        for (k = 1; k < WIDTH; k = k + 1) begin
            for (l = 0; l < WIDTH + k; l = l + 1) begin
                if (l == 0) begin
                    // First bit: half adder
                    half_adder ha(
                        .a(partial_products[k][l]),
                        .b(sum[k-1][l]),
                        .sum(sum[k][l]),
                        .cout(carry[k][l])
                    );
                end else begin
                    // Other bits: full adder
                    full_adder fa(
                        .a(partial_products[k][l]),
                        .b(sum[k-1][l]),
                        .cin(carry[k-1][l-1]),
                        .sum(sum[k][l]),
                        .cout(carry[k][l])
                    );
                end
            end
        end
    end

    // Step 3: Final Summation Using a Carry-Propagate Adder (CPA)
    wire [2*WIDTH:0] final_sum;
    ripple_carry_adder #(2*WIDTH) rca (
        .a(sum[WIDTH-1][WIDTH+WIDTH-1:0]), // Final reduced sum
        .b(carry[WIDTH-1][WIDTH+WIDTH-1:0]), // Final reduced carry
        .sum(final_sum)
    );

    // Step 4: Output Assignment
    assign Y = final_sum[2*WIDTH-1:0]; // Final product

endmodule
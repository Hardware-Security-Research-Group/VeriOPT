// Step 1: Partial Product Generation
module partial_product_gen #(
    parameter WIDTH = 8
) (
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    output [WIDTH-1:0][WIDTH-1:0] partial_products
);
    // Generate all partial products in parallel using bitwise AND operations
    genvar i;
    generate
        for (i = 0; i < WIDTH; i++) begin
            // Generate each partial product
            genvar j;
            for (j = 0; j < WIDTH; j++) begin
                assign partial_products[i][j] = A[i] & B[j];
            end
        end
    endgenerate
endmodule

// Helper module: Full Adder
module full_adder (
    input [7:0] a,
    input [7:0] b,
    input [7:0] cin,
    output [7:0] sum,
    output [7:0] cout
);
    // Implement the full adder using bitwise XOR and AND operations
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

// Helper module: Half Adder
module half_adder (
    input [7:0] a,
    input [7:0] b,
    output [7:0] sum,
    output [7:0] cout
);
    // Implement the half adder using bitwise XOR and AND operations
    assign sum = a ^ b;
    assign cout = a & b;
endmodule

// Step 2: Carry-Save Adder (CSA) Reduction
module csa_reducer #(
    parameter WIDTH = 8
) (
    input [WIDTH-1:0][WIDTH-1:0] partial_products,
    output [WIDTH-1:0][WIDTH-1:0] reduced_products
);
    // Implement the CSA reduction using multiple layers of full adders
    wire [WIDTH-1:0][WIDTH-1:0] sum1;
    wire [WIDTH-1:0][WIDTH-1:0] carry1;
    wire [WIDTH-1:0][WIDTH-1:0] sum2;
    wire [WIDTH-1:0][WIDTH-1:0] carry2;
    
    // Fix: Use correct indexing for partial_products
    genvar i;
    generate
        for (i = 0; i < WIDTH-1; i++) begin
            // Implement the first layer of reduction
            full_adder fa1 (
                .a(partial_products[i]),
                .b(partial_products[i+1]),
                .cin(8'd0),  // Fix: Initialize cin to 0
                .sum(sum1[i]),
                .cout(carry1[i])
            );
        end
    endgenerate
    
    generate
        for (i = 0; i < WIDTH-2; i++) begin
            // Implement the second layer of reduction
            full_adder fa2 (
                .a(sum1[i]),
                .b(carry1[i]),
                .cin(8'd0),  // Fix: Initialize cin to 0
                .sum(sum2[i]),
                .cout(carry2[i])
            );
        end
    endgenerate
    
    // Fix: Assign the reduced products to the output
    assign reduced_products[0] = partial_products[0];
    assign reduced_products[1] = sum1[0];
    assign reduced_products[WIDTH-1] = carry2[WIDTH-3];
    for (i = 2; i < WIDTH-1; i++) begin
        assign reduced_products[i] = sum2[i-2];
    end
endmodule

// Step 3: Final Carry-Propagate Adder (CPA)
module final_cpa #(
    parameter WIDTH = 8
) (
    input [WIDTH-1:0][WIDTH-1:0] reduced_products,
    output [2*WIDTH-1:0] product
);
    // Implement the final CPA using a ripple carry adder
    wire [WIDTH-1:0] sum;
    wire [WIDTH-1:0] carry;
    
    // Fix: Initialize carry to 0
    assign carry[0] = 8'd0;
    
    genvar i;
    generate
        for (i = 0; i < WIDTH-1; i++) begin
            // Implement the ripple carry adder
            full_adder fa (
                .a(reduced_products[i]),
                .b(i == 0 ? 8'd0 : reduced_products[i-1]),
                .cin(carry[i]),
                .sum(sum[i]),
                .cout(carry[i+1])
            );
        end
    endgenerate
    
    // Fix: Assign the final product to the output
    assign product[WIDTH-1:0] = sum;
    assign product[2*WIDTH-1:WIDTH] = {WIDTH-1{carry[WIDTH-1]}};
endmodule

// Step 4: Module Instantiation and Interconnection
module wallace_tree_mult #(
    parameter WIDTH = 8
) (
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    output [2*WIDTH-1:0] Y
);
    // Instantiate the partial product generation, CSA reduction, and CPA modules
    wire [WIDTH-1:0][WIDTH-1:0] partial_products;
    wire [WIDTH-1:0][WIDTH-1:0] reduced_products;
    
    // Fix: Correctly instantiate and connect the modules
    partial_product_gen pp_gen (.A(A), .B(B), .partial_products(partial_products));
    csa_reducer csa_red (.partial_products(partial_products), .reduced_products(reduced_products));
    final_cpa final_cpa (.reduced_products(reduced_products), .product(Y));
endmodule
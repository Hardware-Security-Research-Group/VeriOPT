// Module for Full Adder
module full_adder (
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule

// Module for Half Adder
module half_adder (
    input a,
    input b,
    output sum,
    output cout
);
    assign sum = a ^ b;
    assign cout = a & b;
endmodule

// Module for Wallace Tree Multiplier
module wallace_tree_mult #(
    parameter WIDTH = 8
) (
    input [WIDTH-1:0] A,  // Operand A
    input [WIDTH-1:0] B,  // Operand B
    output [2*WIDTH-1:0] Y // Product output
);

    // Step 1: Partial Product Generation
    wire [WIDTH-1:0] partial_products[WIDTH-1:0];
    genvar i, j;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin: partial_product_gen
            for (j = 0; j < WIDTH; j = j + 1) begin: bit_gen
                assign partial_products[i][j] = A[j] & B[i]; // 1a. AND operation for partial products
            end
        end
    endgenerate

    // Step 2: Wallace Tree Reduction Using CSA
    // Adjusted to ensure proper propagation and connection of signals
    wire [2*WIDTH:0] sum[WIDTH:0];
    wire [2*WIDTH:0] carry[WIDTH:0];
    assign sum[0] = {{WIDTH{1'b0}}, partial_products[0]}; // Align the partial products
    assign carry[0] = {2*WIDTH+1{1'b0}}; // Initialize carry

    // 2a. CSA Reduction Layers
    generate
        for (i = 1; i < WIDTH; i = i + 1) begin: csa_layer
            for (j = 0; j < 2*WIDTH; j = j + 1) begin: bit_reduction
                if (j < WIDTH + i) begin
                    if (j == 0) begin
                        half_adder ha (
                            .a(partial_products[i][j]),
                            .b(sum[i-1][j]),
                            .sum(sum[i][j]),
                            .cout(carry[i][j+1])
                        );
                    end else begin
                        full_adder fa (
                            .a(partial_products[i][j]),
                            .b(sum[i-1][j]),
                            .cin(carry[i-1][j]),
                            .sum(sum[i][j]),
                            .cout(carry[i][j+1])
                        );
                    end
                end else begin
                    assign sum[i][j] = sum[i-1][j]; // Propagate previous sums
                    assign carry[i][j] = carry[i-1][j]; // Propagate previous carries
                end
            end
        end
    endgenerate

    // Step 3: Final Carry-Propagate Adder (CPA)
    wire [2*WIDTH:0] final_sum;
    wire [2*WIDTH:0] final_carry;

    // Properly compute final sum and carry
    assign final_sum = sum[WIDTH-1];
    assign final_carry = carry[WIDTH-1] << 1; // Shift carry by one for CPA

    // 3a. Ripple Carry Adder for Final Sum
    // Added explicit handling for each bit
    wire [2*WIDTH:0] result;
    assign result = final_sum + final_carry; // Ensure all bits are connected and computed
    assign Y = result[2*WIDTH-1:0]; // Assign only the relevant bits to Y

endmodule
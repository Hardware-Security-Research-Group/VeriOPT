module wallace_tree_mult #(
    parameter WIDTH = 8
) (
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    output [2*WIDTH-1:0] Y
);

    // Step 1: Partial Product Generation
    wire [WIDTH-1:0][WIDTH-1:0] partial_products;
    genvar i, j;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin : gen_partial_products
            for (j = 0; j < WIDTH; j = j + 1) begin : gen_partial_product_bits
                assign partial_products[i][j] = A[i] & B[j];
            end
        end
    endgenerate

    // Intermediate wires for CSA stages
    wire [2*WIDTH-1:0] sum[0:WIDTH-1];
    wire [2*WIDTH-1:0] carry[0:WIDTH-1];

    // Initialize sum and carry for the first row
    assign sum[0] = { {WIDTH{1'b0}}, partial_products[0] };
    assign carry[0] = {2*WIDTH{1'b0}};

    // Step 2: Carry-Save Adder (CSA) Stages
    generate
        for (i = 1; i < WIDTH; i = i + 1) begin : csa_stages
            for (j = 0; j < 2*WIDTH-1; j = j + 1) begin : csa_bits
                if (j < WIDTH) begin
                    // Full adders for columns with enough elements
                    full_adder u_full_adder (
                        .a(sum[i-1][j]),
                        .b(partial_products[i][j]),
                        .cin(carry[i-1][j]),
                        .sum(sum[i][j]),
                        .cout(carry[i][j+1])
                    );
                end else begin
                    // No partial product contribution in this position, just propagate
                    assign sum[i][j] = sum[i-1][j];
                    assign carry[i][j+1] = carry[i-1][j+1];
                end
            end
        end
    endgenerate

    // Final CPA stage to sum up the last two rows
    wire [2*WIDTH-1:0] final_sum;
    wire final_carry;
    assign {final_carry, final_sum} = sum[WIDTH-1] + carry[WIDTH-1];

    // Step 4: Output the Result
    assign Y = final_sum;

endmodule

// Full adder module used in CSA stages
module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (cin & a);
endmodule
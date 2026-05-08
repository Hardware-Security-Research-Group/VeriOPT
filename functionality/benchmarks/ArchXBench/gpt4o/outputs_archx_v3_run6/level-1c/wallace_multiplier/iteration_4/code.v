module wallace_tree_mult #(
    parameter WIDTH = 8
) (
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    output reg [2*WIDTH-1:0] Y  // Changed Y to a reg for proper assignment in always block
);

    // Step 1: Partial Product Generation
    wire [WIDTH-1:0][WIDTH-1:0] partial_products;
    genvar i, j;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin : gen_partial_products
            for (j = 0; j < WIDTH; j = j + 1) begin : gen_partial_product_bits
                // Generating partial products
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
                    // Propagate remaining bits as they are
                    assign sum[i][j] = sum[i-1][j];
                    assign carry[i][j+1] = carry[i-1][j+1];
                end
            end
        end
    endgenerate

    // Step 3: Final CPA stage to sum up the last two rows using a Ripple Carry Adder
    wire [2*WIDTH-1:0] final_sum;
    wire final_carry;
    ripple_carry_adder #(.WIDTH(2*WIDTH)) final_adder (
        .a(sum[WIDTH-1]),
        .b(carry[WIDTH-1]),
        .cin(1'b0),
        .sum(final_sum),
        .cout(final_carry)
    );

    // Step 4: Output the Result
    always @(*) begin
        Y = final_sum;  // Use always block to ensure Y captures final_sum correctly
    end

endmodule

// Full adder module used in CSA stages
module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    // Full adder logic
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (cin & a);
endmodule

// Ripple carry adder module for final addition
module ripple_carry_adder #(parameter WIDTH = 16) (
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input cin,
    output [WIDTH-1:0] sum,
    output cout
);
    wire [WIDTH:0] carry;
    assign carry[0] = cin;
    
    genvar k;
    generate
        for (k = 0; k < WIDTH; k = k + 1) begin : rca_bits
            // Full adder instantiation for each bit
            full_adder u_full_adder (
                .a(a[k]),
                .b(b[k]),
                .cin(carry[k]),
                .sum(sum[k]),
                .cout(carry[k+1])
            );
        end
    endgenerate
    // Final carry-out
    assign cout = carry[WIDTH];
endmodule
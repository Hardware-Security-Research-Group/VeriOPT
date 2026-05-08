`timescale 1ns/1ns

// Full Adder module for CSA
module full_adder (
    input a, b, cin,
    output sum, cout
);
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (cin & a);
endmodule

// Half Adder module for CSA
module half_adder (
    input a, b,
    output sum, cout
);
    assign sum = a ^ b;
    assign cout = a & b;
endmodule

// Wallace Tree Multiplier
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
        for (i = 0; i < WIDTH; i = i + 1) begin : partial_product_generation
            for (j = 0; j < WIDTH; j = j + 1) begin : bit_product
                assign partial_products[i][j] = A[j] & B[i];
            end
        end
    endgenerate

    // Step 2: Reduction using Carry-Save Adders (CSAs)
    // Intermediate wires for CSA stages
    wire [WIDTH:0] sum [WIDTH-1:0];
    wire [WIDTH:0] carry [WIDTH-1:0];
    
    // Fix: Ensure all CSA layers are defined to reduce to two rows
    generate
        for (i = 0; i < WIDTH-1; i = i + 1) begin : csa_stage
            for (j = 0; j < WIDTH; j = j + 1) begin : adder_stage
                if (i == 0) begin
                    // First stage uses half adders for initial columns
                    half_adder ha (
                        .a(partial_products[i][j]),
                        .b(partial_products[i+1][j]),
                        .sum(sum[i][j]),
                        .cout(carry[i][j])
                    );
                end else if (j < WIDTH-1) begin
                    // Use full adders for subsequent layers
                    full_adder fa (
                        .a(sum[i-1][j]),
                        .b(carry[i-1][j+1]),
                        .cin(partial_products[i+2][j]),
                        .sum(sum[i][j]),
                        .cout(carry[i][j])
                    );
                end else begin
                    // Last bit column only requires a half adder
                    half_adder ha (
                        .a(sum[i-1][j]),
                        .b(carry[i-1][j+1]),
                        .sum(sum[i][j]),
                        .cout(carry[i][j])
                    );
                end
            end
        end
    endgenerate

    // Step 3: Final Carry-Propagate Adder (CPA)
    // Fix: Corrected RCA logic to handle carry propagation correctly
    wire [2*WIDTH-1:0] final_sum;
    wire [2*WIDTH:0] final_carry; // Adjusted width for carry

    // Initialize the final sum and carry
    assign final_sum[0] = sum[WIDTH-2][0];
    assign final_carry[0] = 1'b0; // Initialize carry to zero

    // Ripple Carry Adder logic
    generate
        for (i = 1; i < 2*WIDTH; i = i + 1) begin : rca_stage
            assign final_sum[i] = sum[WIDTH-2][i] ^ carry[WIDTH-2][i] ^ final_carry[i-1];
            assign final_carry[i] = (sum[WIDTH-2][i] & carry[WIDTH-2][i]) | (sum[WIDTH-2][i] & final_carry[i-1]) | (carry[WIDTH-2][i] & final_carry[i-1]);
        end
    endgenerate

    // Step 4: Output Assignment
    assign Y = final_sum;

endmodule
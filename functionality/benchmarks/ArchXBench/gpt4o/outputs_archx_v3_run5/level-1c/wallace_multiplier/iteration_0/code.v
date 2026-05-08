// Helper module: Full Adder
module full_adder(
    input a, b, cin,
    output sum, cout
);
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule

// Helper module: Half Adder
module half_adder(
    input a, b,
    output sum, cout
);
    assign sum = a ^ b;
    assign cout = a & b;
endmodule

module wallace_tree_mult #(
    parameter WIDTH = 8
) (
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    output [2*WIDTH-1:0] Y
);

    // Step 1: Partial Product Generation
    // Generate partial products PP[i][j] = A[i] & B[j]
    wire [WIDTH-1:0] PP[WIDTH-1:0];
    genvar i, j;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin : PP_GEN
            for (j = 0; j < WIDTH; j = j + 1) begin : PP_GEN_INNER
                assign PP[i][j] = A[i] & B[j];
            end
        end
    endgenerate

    // Step 2: Reduce Partial Products with CSA
    // Define wires to handle intermediate sums and carries
    // Use a tree structure to reduce to two rows
    wire [2*WIDTH-1:0] sum[WIDTH-2:0];
    wire [2*WIDTH-1:0] carry[WIDTH-2:0];

    // CSA Reduction: Use multiple stages to reduce the matrix
    generate
        for (i = 0; i < WIDTH-1; i = i + 1) begin : CSA_STAGE
            for (j = 0; j < 2*WIDTH-1; j = j + 1) begin : CSA_STAGE_INNER
                if (j < WIDTH) begin
                    // Handle elements within matrix width
                    if (i == 0) begin
                        // First layer reduction uses Half Adder and Full Adder
                        if (j == 0) begin
                            half_adder HA (
                                .a(PP[i][j]),
                                .b(PP[i+1][j]),
                                .sum(sum[i][j]),
                                .cout(carry[i][j+1])
                            );
                        end else begin
                            full_adder FA (
                                .a(PP[i][j]),
                                .b(PP[i+1][j]),
                                .cin(PP[i+2][j]),
                                .sum(sum[i][j]),
                                .cout(carry[i][j+1])
                            );
                        end
                    end else begin
                        // Subsequent layers use Full Adder
                        full_adder FA (
                            .a(sum[i-1][j]),
                            .b(carry[i-1][j]),
                            .cin(PP[i+1][j]),
                            .sum(sum[i][j]),
                            .cout(carry[i][j+1])
                        );
                    end
                end else begin
                    // Handle overflow elements
                    assign sum[i][j] = carry[i-1][j];
                end
            end
        end
    endgenerate

    // Step 3: Final Summation with CPA
    // Sum the final two rows using a ripple carry adder
    wire [2*WIDTH-1:0] final_sum;
    wire carry_out;
    
    assign {carry_out, final_sum} = sum[WIDTH-2] + carry[WIDTH-2];

    // Assign the result to Y
    assign Y = final_sum;

endmodule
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
    // Initialize sums and carries for each stage
    reg [2*WIDTH-1:0] sum[WIDTH-1:0];
    reg [2*WIDTH-1:0] carry[WIDTH-1:0];

    // Ensure all sums and carries are initialized to zero
    integer k;
    initial begin
        for (k = 0; k < WIDTH; k = k + 1) begin
            sum[k] = 0;
            carry[k] = 0;
        end
    end

    // CSA Reduction: Use multiple stages to reduce the matrix
    always @(*) begin
        integer col, row;
        for (row = 0; row < WIDTH-1; row = row + 1) begin
            for (col = 0; col < WIDTH; col = col + 1) begin
                if (col == 0) begin
                    // First column uses Half-Adder
                    half_adder HA (
                        .a(PP[row][col]),
                        .b(PP[row+1][col]),
                        .sum(sum[row][col]),
                        .cout(carry[row][col+1])
                    );
                end else begin
                    // Other columns use Full-Adder
                    full_adder FA (
                        .a(PP[row][col]),
                        .b(PP[row+1][col]),
                        .cin(carry[row][col]),
                        .sum(sum[row][col]),
                        .cout(carry[row][col+1])
                    );
                end
            end
        end
    end

    // Step 3: Final Summation with CPA
    // Sum the final two rows using a ripple carry adder
    wire [2*WIDTH-1:0] final_sum;
    wire carry_out;

    // Correctly assign the final two rows from the CSA stages to the CPA
    assign {carry_out, final_sum} = sum[WIDTH-2] + carry[WIDTH-2];

    // Assign the result to Y
    assign Y = final_sum;

endmodule
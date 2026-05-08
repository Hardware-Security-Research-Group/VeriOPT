// Full Adder Module Definition
module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    // Logic for summation and carry in a full adder
    assign sum = a ^ b ^ cin; // Sum calculation
    assign cout = (a & b) | (b & cin) | (a & cin); // Carry-out calculation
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
    wire [WIDTH-1:0] partial_products[WIDTH-1:0];
    genvar i, j;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin : gen_partial_products
            for (j = 0; j < WIDTH; j = j + 1) begin : gen_pp_bits
                // Generate partial product bits by ANDing each bit of A and B
                assign partial_products[i][j] = A[i] & B[j];
            end
        end
    endgenerate

    // Step 2: Reduction using Carry-Save Adders (CSAs)
    wire [2*WIDTH-1:0] sum[WIDTH:0]; // Adjusted indexing to include initial partial products
    wire [2*WIDTH-1:0] carry[WIDTH:0]; // Adjusted indexing to ensure proper initialization 

    // Initialize the first row of sum and carry
    assign sum[0] = {{WIDTH{1'b0}}, partial_products[0]}; // Correctly initialize with zeros
    assign carry[0] = {2*WIDTH{1'b0}}; // Ensure carry is initialized with the correct width

    // Reduction stages
    generate
        for (i = 1; i < WIDTH; i = i + 1) begin : reduction_stages
            // Temporary wires for summing
            wire [2*WIDTH-1:0] temp_sum;
            wire [2*WIDTH-1:0] temp_carry;
            
            for (j = 0; j < 2*WIDTH; j = j + 1) begin : column_reduction
                if (j < (WIDTH + i)) begin
                    // Use Full Adders for reduction
                    full_adder fa(
                        .a((j < WIDTH) ? partial_products[i][j] : 1'b0),
                        .b(sum[i-1][j]),
                        .cin(carry[i-1][j]),
                        .sum(temp_sum[j]),
                        .cout(temp_carry[j+1 < 2*WIDTH ? j+1 : j]) // Ensure no out-of-bounds access
                    );
                end else begin
                    // No operation needed beyond the current width
                    assign temp_sum[j] = sum[i-1][j];
                    assign temp_carry[j+1 < 2*WIDTH ? j+1 : j] = carry[i-1][j];
                end
            end

            // Assign the temporary results back to sum and carry arrays
            assign sum[i] = temp_sum;
            assign carry[i] = temp_carry;
        end
    endgenerate

    // Step 3: Final Summation using Carry-Propagate Adder (CPA)
    wire [2*WIDTH-1:0] final_sum;
    wire carry_out;

    // Calculate the final sum by adding the last two rows of sums
    assign {carry_out, final_sum} = sum[WIDTH-1] + carry[WIDTH-1];

    // Step 4: Output Assignment
    // Assign the final computed product to the output Y
    assign Y = final_sum;

endmodule
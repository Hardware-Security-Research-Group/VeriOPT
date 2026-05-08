module wallace_tree_mult #(
    parameter WIDTH = 8
) (
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    output [2*WIDTH-1:0] Y
);

// Step 2: Partial Product Generation
wire [WIDTH-1:0] partial_products[WIDTH-1:0];

genvar i, j;
generate
    for (i = 0; i < WIDTH; i = i + 1) begin : gen_partial_products
        for (j = 0; j < WIDTH; j = j + 1) begin : gen_bits
            assign partial_products[i][j] = A[i] & B[j];
        end
    end
endgenerate

// Step 3: Initial Setup for CSA Layers
// Calculate required number of CSA stages
localparam CSA_STAGES = $clog2(WIDTH);

// Intermediate wires to store CSA results
wire [WIDTH:0] CSA_layers_sum[CSA_STAGES-1:0][WIDTH-1:0];
wire [WIDTH:0] CSA_layers_carry[CSA_STAGES-1:0][WIDTH-1:0];

// Step 4: Carry-Save Adder (CSA) Stages
// Implement full CSA stages to reduce the partial products
generate
    for (i = 0; i < CSA_STAGES; i = i + 1) begin : gen_CSA_stages
        for (j = 0; j < WIDTH; j = j + 1) begin : gen_full_adders
            if (i == 0) begin
                // First stage, use partial products
                if (j < WIDTH - 2) begin
                    full_adder FA1(
                        .a(partial_products[j][i]), 
                        .b(partial_products[j+1][i]), 
                        .cin(partial_products[j+2][i]), 
                        .sum(CSA_layers_sum[i][j]), 
                        .cout(CSA_layers_carry[i][j])
                    );
                end else begin
                    assign CSA_layers_sum[i][j] = partial_products[j][i];
                    assign CSA_layers_carry[i][j] = 0;
                end
            end else begin
                // Subsequent stages, use previous CSA outputs
                if (j < WIDTH - 1) begin
                    full_adder FA2(
                        .a(CSA_layers_sum[i-1][j]), 
                        .b(CSA_layers_carry[i-1][j]), 
                        .cin(CSA_layers_sum[i-1][j+1]), 
                        .sum(CSA_layers_sum[i][j]), 
                        .cout(CSA_layers_carry[i][j])
                    );
                end else begin
                    assign CSA_layers_sum[i][j] = CSA_layers_sum[i-1][j];
                    assign CSA_layers_carry[i][j] = 0;
                end
            end
        end
    end
endgenerate

// Step 5: Final Carry-Propagate Adder (CPA)
wire [2*WIDTH-1:0] final_sum;
wire carry_out;

ripple_carry_adder #(WIDTH) CPA (
    .a(CSA_layers_sum[CSA_STAGES-1][0]),
    .b(CSA_layers_carry[CSA_STAGES-1][0]),
    .sum(final_sum[WIDTH-1:0]),
    .carry(carry_out)
);

// Step 6: Output Assignment
// Combine final sum and carry to produce the result
assign Y = {carry_out, final_sum[WIDTH-1:0]};

endmodule

// Full Adder Module
module full_adder(
    input a, b, cin,
    output sum, cout
);
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (cin & a);
endmodule

// Ripple Carry Adder Module
module ripple_carry_adder #(parameter WIDTH = 8) (
    input [WIDTH-1:0] a, b,
    output [WIDTH-1:0] sum,
    output carry
);
    wire [WIDTH:0] carry_internal;
    assign carry_internal[0] = 1'b0; // Initial carry is zero

    genvar k;
    generate
        for (k = 0; k < WIDTH; k = k + 1) begin : gen_ripple_carry_adder
            full_adder FA3(
                .a(a[k]), 
                .b(b[k]), 
                .cin(carry_internal[k]), 
                .sum(sum[k]), 
                .cout(carry_internal[k+1])
            );
        end
    endgenerate

    assign carry = carry_internal[WIDTH];
endmodule
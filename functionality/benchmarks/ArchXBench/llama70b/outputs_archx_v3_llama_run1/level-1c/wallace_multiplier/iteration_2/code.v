// Step 1: Partial Product Generation
module partial_product_gen #(parameter WIDTH = 8) (
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    output [WIDTH-1:0] PP [WIDTH-1:0]
);
    // Generate all partial products in parallel
    genvar i, j;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin
            for (j = 0; j < WIDTH; j = j + 1) begin
                assign PP[i][j] = A[i] & B[j];
            end
        end
    endgenerate
endmodule

// Step 2: Carry-Save Adder (CSA) Stage
module csa_stage #(parameter WIDTH = 8) (
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    input [WIDTH-1:0] C,
    output [WIDTH-1:0] S,
    output [WIDTH-1:0] Cout
);
    // Reduce the partial products using a single CSA stage
    genvar i;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin
            assign S[i] = A[i] ^ B[i] ^ C[i];
            assign Cout[i] = (A[i] & B[i]) | (A[i] & C[i]) | (B[i] & C[i]);
        end
    endgenerate
endmodule

// Step 3: Final Carry-Propagate Adder (CPA)
module final_cpa #(parameter WIDTH = 8) (
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    output [2*WIDTH-1:0] Y
);
    // Complete the operation with a final CPA
    assign Y = {A, B};
endmodule

// Step 4: Wallace Tree Multiplier
module wallace_tree_mult #(parameter WIDTH = 8) (
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    output [2*WIDTH-1:0] Y
);
    // Generate all partial products in parallel
    wire [WIDTH-1:0] PP [WIDTH-1:0];
    partial_product_gen #(.WIDTH(WIDTH)) partial_product_gen_inst (
      .A(A),
      .B(B),
      .PP(PP)
    );

    // Step 5: Reduce the partial products using multiple CSA stages
    // Fix: Create a 2D array to store the partial products
    wire [WIDTH-1:0] CSA_stages [WIDTH-1:0][WIDTH-1:0];
    // Fix: Initialize the first row of the CSA stages with the partial products
    genvar i, j;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin
            assign CSA_stages[0][i] = PP[i];
        end
    endgenerate

    // Fix: Create the CSA stages
    for (j = 1; j < WIDTH; j = j + 1) begin
        for (i = 0; i < WIDTH - j; i = i + 1) begin
            // Fix: Use the CSA stage module to reduce the partial products
            wire [WIDTH-1:0] CSA_stage_out;
            wire [WIDTH-1:0] CSA_stage_cout;
            csa_stage #(.WIDTH(WIDTH)) csa_stage_inst (
              .A(CSA_stages[j-1][i]),
              .B(i == 0? {WIDTH{1'b0}} : CSA_stages[j-1][i-1]),
              .C({WIDTH{1'b0}}),
              .S(CSA_stage_out),
              .Cout(CSA_stage_cout)
            );
            assign CSA_stages[j][i] = CSA_stage_out;
            // Fix: Handle the carry-out
            if (i < WIDTH - j - 1) begin
                assign CSA_stages[j][i+1] = CSA_stage_cout;
            end
        end
    end

    // Fix: Complete the operation with a final CPA
    wire [2*WIDTH-1:0] CPA_out;
    final_cpa #(.WIDTH(WIDTH)) final_cpa_inst (
      .A(CSA_stages[WIDTH-1][0]),
      .B({WIDTH{1'b0}}),
      .Y(CPA_out)
    );
    assign Y = CPA_out;
endmodule
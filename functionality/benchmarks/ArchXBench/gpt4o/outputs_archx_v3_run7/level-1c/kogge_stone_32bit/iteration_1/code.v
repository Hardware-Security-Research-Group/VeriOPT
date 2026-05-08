module ksa_32bit (
    input  [31:0] A,
    input  [31:0] B,
    input         Cin,
    output [31:0] Sum,
    output        Cout
);

    // Internal signals for Generate and Propagate
    wire [31:0] G, P;
    wire [31:0] C; // Carry signals

    // Intermediate signals for the prefix tree stages
    wire [31:0] G_stage [0:4];
    wire [31:0] P_stage [0:4];

    // Step 1: Initial Generate and Propagate Calculation
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : gen_prop_calc
            assign G[i] = A[i] & B[i];     // Generate signal
            assign P[i] = A[i] ^ B[i];     // Propagate signal
        end
    endgenerate

    // Initializing the first stage of the prefix tree
    assign G_stage[0] = G;
    assign P_stage[0] = P;

    // Step 2: Prefix Tree Construction
    // Stage 1
    generate
        for (i = 1; i < 32; i = i + 1) begin: stage1
            if (i >= 1) begin
                black_cell bc1(G_stage[0][i], P_stage[0][i], G_stage[0][i-1], G_stage[1][i], P_stage[1][i]);
            end else begin
                assign G_stage[1][i] = G_stage[0][i];
                assign P_stage[1][i] = P_stage[0][i];
            end
        end
    endgenerate

    // Stage 2
    generate
        for (i = 2; i < 32; i = i + 1) begin: stage2
            if (i >= 2) begin
                black_cell bc2(G_stage[1][i], P_stage[1][i], G_stage[1][i-2], G_stage[2][i], P_stage[2][i]);
            end else begin
                assign G_stage[2][i] = G_stage[1][i];
                assign P_stage[2][i] = P_stage[1][i];
            end
        end
    endgenerate

    // Stage 3
    generate
        for (i = 4; i < 32; i = i + 1) begin: stage3
            if (i >= 4) begin
                black_cell bc3(G_stage[2][i], P_stage[2][i], G_stage[2][i-4], G_stage[3][i], P_stage[3][i]);
            end else begin
                assign G_stage[3][i] = G_stage[2][i];
                assign P_stage[3][i] = P_stage[2][i];
            end
        end
    endgenerate

    // Stage 4
    generate
        for (i = 8; i < 32; i = i + 1) begin: stage4
            if (i >= 8) begin
                black_cell bc4(G_stage[3][i], P_stage[3][i], G_stage[3][i-8], G_stage[4][i], P_stage[4][i]);
            end else begin
                assign G_stage[4][i] = G_stage[3][i];
                assign P_stage[4][i] = P_stage[3][i];
            end
        end
    endgenerate

    // Step 3: Final Carry Calculation
    assign C[0] = Cin;
    generate
        for (i = 1; i < 32; i = i + 1) begin : carry_out_calc
            // Corrected carry propagation logic
            assign C[i] = G_stage[4][i-1] | (P_stage[4][i-1] & C[i-1]);
        end
    endgenerate

    // Step 4: Sum Calculation
    generate
        for (i = 0; i < 32; i = i + 1) begin : sum_calc
            assign Sum[i] = P[i] ^ C[i];
        end
    endgenerate

    // Step 5: Carry-Out Calculation
    // Ensure Cout is derived from the correct final stage
    assign Cout = G_stage[4][31] | (P_stage[4][31] & C[31]);

endmodule

// Corrected Black cell module for prefix tree stages
module black_cell(
    input  G1,
    input  P1,
    input  G2,
    output G_out,
    output P_out
);
    assign G_out = G1 | (P1 & G2);
    assign P_out = P1 & P2; // Correcting the logic here
endmodule

// Gray cell module for prefix tree stages (if needed for specific cases)
// Uncomment and use if gray cells are necessary
// module gray_cell(
//     input  G1,
//     input  P1,
//     input  G2,
//     output G_out
// );
//     assign G_out = G1 | (P1 & G2);
// endmodule
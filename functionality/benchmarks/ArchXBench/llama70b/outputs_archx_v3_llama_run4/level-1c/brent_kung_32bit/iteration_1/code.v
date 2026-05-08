// Module to compute generate (G) and propagate (P) signals
module gen_prop(
    input  [31:0] A,
    input  [31:0] B,
    output [31:0] G,
    output [31:0] P
);
    // Step 2: Compute G and P signals for each bit position
    genvar i;
    generate
        for (i = 0; i < 32; i++) begin
            assign G[i] = A[i] & B[i]; // Step 2: Compute G signal
            assign P[i] = A[i] | B[i]; // Step 2: Compute P signal
        end
    endgenerate
endmodule

// Module to compute carry bits using a prefix tree
module prefix_tree(
    input  [31:0] G,
    input  [31:0] P,
    input         Cin,
    output [31:0] C
);
    // Step 3: Construct the prefix tree with log₂(N) + 1 stages
    wire [15:0] stage1_G;
    wire [15:0] stage1_P;
    wire [7:0] stage2_G;
    wire [7:0] stage2_P;
    wire [3:0] stage3_G;
    wire [3:0] stage3_P;
    wire [1:0] stage4_G;
    wire [1:0] stage4_P;
    wire [0:0] stage5_G;

    // Step 3: Compute carry bits for each stage
    genvar i;
    generate
        for (i = 0; i < 16; i++) begin
            // Fix: Corrected indexing for stage1_G and stage1_P
            assign stage1_G[i] = G[i] | (P[i] & (i < 16 ? G[i+1] : Cin));
            assign stage1_P[i] = P[i] & (i < 16 ? P[i+1] : 1'b1);
        end
    endgenerate

    generate
        for (i = 0; i < 8; i++) begin
            // Fix: Corrected indexing for stage2_G and stage2_P
            assign stage2_G[i] = stage1_G[i*2] | (stage1_P[i*2] & stage1_G[i*2+1]);
            assign stage2_P[i] = stage1_P[i*2] & stage1_P[i*2+1];
        end
    endgenerate

    generate
        for (i = 0; i < 4; i++) begin
            // Fix: Corrected indexing for stage3_G and stage3_P
            assign stage3_G[i] = stage2_G[i*2] | (stage2_P[i*2] & stage2_G[i*2+1]);
            assign stage3_P[i] = stage2_P[i*2] & stage2_P[i*2+1];
        end
    endgenerate

    generate
        for (i = 0; i < 2; i++) begin
            // Fix: Corrected indexing for stage4_G and stage4_P
            assign stage4_G[i] = stage3_G[i*2] | (stage3_P[i*2] & stage3_G[i*2+1]);
            assign stage4_P[i] = stage3_P[i*2] & stage3_P[i*2+1];
        end
    endgenerate

    // Fix: Corrected computation for stage5_G
    assign stage5_G[0] = stage4_G[0] | (stage4_P[0] & stage4_G[1]);

    // Step 3: Compute carry bits for each bit position
    assign C[0] = Cin; // Fix: Corrected indexing for C[0]
    assign C[1] = stage5_G[0] | (stage4_P[0] & stage4_G[1]);
    assign C[2] = stage4_G[1];
    assign C[3] = stage3_G[1];
    assign C[4] = stage2_G[1];
    assign C[5] = stage1_G[1];
    assign C[6] = stage1_G[2];
    assign C[7] = stage2_G[2];
    assign C[8] = stage3_G[2];
    assign C[9] = stage4_G[0];
    assign C[10] = stage4_G[1];
    assign C[11] = stage3_G[2];
    assign C[12] = stage2_G[3];
    assign C[13] = stage1_G[3];
    assign C[14] = stage1_G[4];
    assign C[15] = stage2_G[3];
    assign C[16] = stage3_G[3];
    assign C[17] = stage4_G[0];
    assign C[18] = stage4_G[1];
    assign C[19] = stage3_G[3];
    assign C[20] = stage2_G[4];
    assign C[21] = stage1_G[5];
    assign C[22] = stage1_G[6];
    assign C[23] = stage2_G[4];
    assign C[24] = stage3_G[3];
    assign C[25] = stage4_G[0];
    assign C[26] = stage4_G[1];
    assign C[27] = stage3_G[3];
    assign C[28] = stage2_G[5];
    assign C[29] = stage1_G[7];
    assign C[30] = stage1_G[8];
    assign C[31] = stage5_G[0];
endmodule

// Module to compute sum bits
module sum_bits(
    input  [31:0] A,
    input  [31:0] B,
    input  [31:0] C,
    output [31:0] Sum
);
    // Step 4: Compute sum bits
    assign Sum = A ^ B ^ C;
endmodule

// Step 1: Define the module and its ports
module bka_32bit (
    input  [31:0] A,
    input  [31:0] B,
    input         Cin,
    output [31:0] Sum,
    output        Cout
);
    // Step 2: Compute generate (G) and propagate (P) signals
    wire [31:0] G;
    wire [31:0] P;
    gen_prop gen_prop_inst(
        .A(A),
        .B(B),
        .G(G),
        .P(P)
    );

    // Step 3: Construct the prefix tree
    wire [31:0] C;
    prefix_tree prefix_tree_inst(
        .G(G),
        .P(P),
        .Cin(Cin),
        .C(C)
    );

    // Step 4: Compute sum bits
    sum_bits sum_bits_inst(
        .A(A),
        .B(B),
        .C(C),
        .Sum(Sum)
    );

    // Step 5: Compute the final carry-out
    assign Cout = G[31] | (P[31] & C[31]);
endmodule
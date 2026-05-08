// Define the Black Cell module
module black_cell(
    input Gi_k, Pi_k, Gj_km1,
    output Go_k, Po_k
);
    // Black cell logic
    assign Go_k = Gi_k | (Pi_k & Gj_km1); // Generate output
    assign Po_k = Pi_k & Gj_km1;          // Propagate output
endmodule

// Define the Gray Cell module
module gray_cell(
    input Gi_k, Pi_k, Gj_km1,
    output Go_k
);
    // Gray cell logic
    assign Go_k = Gi_k | (Pi_k & Gj_km1); // Generate output only
endmodule

// Main Kogge-Stone Adder Module
module ksa_32bit (
    input  [31:0] A,
    input  [31:0] B,
    input         Cin,
    output [31:0] Sum,
    output        Cout
);

    // Parameters
    parameter WIDTH = 32;

    // Step 1: Generate and Propagate Signal Calculation
    wire [WIDTH-1:0] G, P;
    wire [WIDTH:0] C;

    assign C[0] = Cin; // Initial carry-in

    genvar i;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin : gen_prop
            assign G[i] = A[i] & B[i];  // Generate signal
            assign P[i] = A[i] ^ B[i];  // Propagate signal
        end
    endgenerate

    // Step 2: Prefix Tree for Carry Computation
    wire [WIDTH-1:0] stage1_G, stage1_P;
    wire [WIDTH-1:0] stage2_G, stage2_P;
    wire [WIDTH-1:0] stage3_G, stage3_P;
    wire [WIDTH-1:0] stage4_G, stage4_P;

    // Stage 1
    generate
        for (i = 0; i < WIDTH; i = i + 2) begin : stage1
            if (i == 0) begin
                assign stage1_G[i] = G[i];
                assign stage1_P[i] = P[i];
            end else begin
                black_cell bc1(G[i], P[i], G[i-1], stage1_G[i], stage1_P[i]);
            end
            assign stage1_G[i+1] = G[i+1];
            assign stage1_P[i+1] = P[i+1];
        end
    endgenerate

    // Stage 2
    generate
        for (i = 0; i < WIDTH; i = i + 4) begin : stage2
            gray_cell gc2(stage1_G[i+2], stage1_P[i+2], stage1_G[i], stage2_G[i+2]);
            assign stage2_G[i] = stage1_G[i];
            assign stage2_P[i] = stage1_P[i];
            assign stage2_G[i+1] = stage1_G[i+1];
            assign stage2_P[i+1] = stage1_P[i+1];
            assign stage2_G[i+3] = stage1_G[i+3];
            assign stage2_P[i+3] = stage1_P[i+3];
        end
    endgenerate

    // Stage 3
    generate
        for (i = 0; i < WIDTH; i = i + 8) begin : stage3
            gray_cell gc3(stage2_G[i+4], stage2_P[i+4], stage2_G[i], stage3_G[i+4]);
            assign stage3_G[i] = stage2_G[i];
            assign stage3_P[i] = stage2_P[i];
            assign stage3_G[i+1] = stage2_G[i+1];
            assign stage3_P[i+1] = stage2_P[i+1];
            assign stage3_G[i+2] = stage2_G[i+2];
            assign stage3_P[i+2] = stage2_P[i+2];
            assign stage3_G[i+3] = stage2_G[i+3];
            assign stage3_P[i+3] = stage2_P[i+3];
            assign stage3_G[i+5] = stage2_G[i+5];
            assign stage3_P[i+5] = stage2_P[i+5];
            assign stage3_G[i+6] = stage2_G[i+6];
            assign stage3_P[i+6] = stage2_P[i+6];
            assign stage3_G[i+7] = stage2_G[i+7];
            assign stage3_P[i+7] = stage2_P[i+7];
        end
    endgenerate

    // Stage 4
    generate
        gray_cell gc4(stage3_G[8], stage3_P[8], stage3_G[0], stage4_G[8]);
        assign stage4_G[0] = stage3_G[0];
        assign stage4_P[0] = stage3_P[0];
        assign stage4_G[1] = stage3_G[1];
        assign stage4_P[1] = stage3_P[1];
        assign stage4_G[2] = stage3_G[2];
        assign stage4_P[2] = stage3_P[2];
        assign stage4_G[3] = stage3_G[3];
        assign stage4_P[3] = stage3_P[3];
        assign stage4_G[4] = stage3_G[4];
        assign stage4_P[4] = stage3_P[4];
        assign stage4_G[5] = stage3_G[5];
        assign stage4_P[5] = stage3_P[5];
        assign stage4_G[6] = stage3_G[6];
        assign stage4_P[6] = stage3_P[6];
        assign stage4_G[7] = stage3_G[7];
        assign stage4_P[7] = stage3_P[7];
        assign stage4_G[9] = stage3_G[9];
        assign stage4_P[9] = stage3_P[9];
        assign stage4_G[10] = stage3_G[10];
        assign stage4_P[10] = stage3_P[10];
        assign stage4_G[11] = stage3_G[11];
        assign stage4_P[11] = stage3_P[11];
        assign stage4_G[12] = stage3_G[12];
        assign stage4_P[12] = stage3_P[12];
        assign stage4_G[13] = stage3_G[13];
        assign stage4_P[13] = stage3_P[13];
        assign stage4_G[14] = stage3_G[14];
        assign stage4_P[14] = stage3_P[14];
        assign stage4_G[15] = stage3_G[15];
        assign stage4_P[15] = stage3_P[15];
    endgenerate

    // Step 3: Sum and Carry-Out Calculation
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin : sum_calc
            assign Sum[i] = P[i] ^ C[i]; // Sum calculation
        end
    endgenerate

    assign Cout = C[WIDTH]; // Final carry-out

endmodule
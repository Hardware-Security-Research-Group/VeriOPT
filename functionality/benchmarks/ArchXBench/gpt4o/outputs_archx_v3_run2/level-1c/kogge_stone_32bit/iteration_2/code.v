// Define the Black Cell module
module black_cell(
    input Gi_k, Pi_k, Gj_km1,
    output Go_k, Po_k
);
    // Corrected Black cell logic
    assign Go_k = Gi_k | (Pi_k & Gj_km1); // Generate output
    assign Po_k = Pi_k & Gj_km1;          // Propagate output
endmodule

// Define the Gray Cell module
module gray_cell(
    input Gi_k, Pi_k, Gj_km1,
    output Go_k
);
    // Corrected Gray cell logic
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

    // Step 2: Extended Prefix Tree for Carry Computation
    wire [WIDTH-1:0] stage1_G, stage1_P;
    wire [WIDTH-1:0] stage2_G, stage2_P;
    wire [WIDTH-1:0] stage3_G, stage3_P;
    wire [WIDTH-1:0] stage4_G, stage4_P;
    wire [WIDTH-1:0] stage5_G, stage5_P;

    // Stage 1
    generate
        for (i = 0; i < WIDTH; i = i + 2) begin : stage1
            if (i == 0) begin
                assign stage1_G[i] = G[i];
                assign stage1_P[i] = P[i];
            end else begin
                black_cell bc1(G[i], P[i], G[i-1], stage1_G[i], stage1_P[i]);
            end
            if (i+1 < WIDTH) begin
                assign stage1_G[i+1] = G[i+1];
                assign stage1_P[i+1] = P[i+1];
            end
        end
    endgenerate

    // Stage 2
    generate
        for (i = 0; i < WIDTH; i = i + 4) begin : stage2
            if (i+2 < WIDTH) begin
                gray_cell gc2(stage1_G[i+2], stage1_P[i+2], stage1_G[i], stage2_G[i+2]);
            end
            if (i+3 < WIDTH) begin
                assign stage2_G[i+3] = stage1_G[i+3];
                assign stage2_P[i+3] = stage1_P[i+3];
            end
            assign stage2_G[i] = stage1_G[i];
            assign stage2_P[i] = stage1_P[i];
            assign stage2_G[i+1] = stage1_G[i+1];
            assign stage2_P[i+1] = stage1_P[i+1];
        end
    endgenerate

    // Stage 3
    generate
        for (i = 0; i < WIDTH; i = i + 8) begin : stage3
            if (i+4 < WIDTH) begin
                gray_cell gc3(stage2_G[i+4], stage2_P[i+4], stage2_G[i], stage3_G[i+4]);
            end
            assign stage3_G[i] = stage2_G[i];
            assign stage3_P[i] = stage2_P[i];
            assign stage3_G[i+1] = stage2_G[i+1];
            assign stage3_P[i+1] = stage2_P[i+1];
            assign stage3_G[i+2] = stage2_G[i+2];
            assign stage3_P[i+2] = stage2_P[i+2];
            assign stage3_G[i+3] = stage2_G[i+3];
            assign stage3_P[i+3] = stage2_P[i+3];
            if (i+5 < WIDTH) begin
                assign stage3_G[i+5] = stage2_G[i+5];
                assign stage3_P[i+5] = stage2_P[i+5];
                assign stage3_G[i+6] = stage2_G[i+6];
                assign stage3_P[i+6] = stage2_P[i+6];
                assign stage3_G[i+7] = stage2_G[i+7];
                assign stage3_P[i+7] = stage2_P[i+7];
            end
        end
    endgenerate

    // Stage 4
    generate
        for (i = 0; i < WIDTH; i = i + 16) begin : stage4
            if (i+8 < WIDTH) begin
                gray_cell gc4(stage3_G[i+8], stage3_P[i+8], stage3_G[i], stage4_G[i+8]);
            end
            assign stage4_G[i] = stage3_G[i];
            assign stage4_P[i] = stage3_P[i];
            assign stage4_G[i+1] = stage3_G[i+1];
            assign stage4_P[i+1] = stage3_P[i+1];
            assign stage4_G[i+2] = stage3_G[i+2];
            assign stage4_P[i+2] = stage3_P[i+2];
            assign stage4_G[i+3] = stage3_G[i+3];
            assign stage4_P[i+3] = stage3_P[i+3];
            assign stage4_G[i+4] = stage3_G[i+4];
            assign stage4_P[i+4] = stage3_P[i+4];
            assign stage4_G[i+5] = stage3_G[i+5];
            assign stage4_P[i+5] = stage3_P[i+5];
            assign stage4_G[i+6] = stage3_G[i+6];
            assign stage4_P[i+6] = stage3_P[i+6];
            assign stage4_G[i+7] = stage3_G[i+7];
            assign stage4_P[i+7] = stage3_P[i+7];
        end
    endgenerate

    // Stage 5: Final stage to ensure full carry propagation
    generate
        for (i = 0; i < WIDTH; i = i + 32) begin : stage5
            if (i+16 < WIDTH) begin
                gray_cell gc5(stage4_G[i+16], stage4_P[i+16], stage4_G[i], stage5_G[i+16]);
            end
            assign stage5_G[i] = stage4_G[i];
            assign stage5_P[i] = stage4_P[i];
            assign stage5_G[i+1] = stage4_G[i+1];
            assign stage5_P[i+1] = stage4_P[i+1];
            assign stage5_G[i+2] = stage4_G[i+2];
            assign stage5_P[i+2] = stage4_P[i+2];
            assign stage5_G[i+3] = stage4_G[i+3];
            assign stage5_P[i+3] = stage4_P[i+3];
            assign stage5_G[i+4] = stage4_G[i+4];
            assign stage5_P[i+4] = stage4_P[i+4];
            assign stage5_G[i+5] = stage4_G[i+5];
            assign stage5_P[i+5] = stage4_P[i+5];
            assign stage5_G[i+6] = stage4_G[i+6];
            assign stage5_P[i+6] = stage4_P[i+6];
            assign stage5_G[i+7] = stage4_G[i+7];
            assign stage5_P[i+7] = stage4_P[i+7];
            if (i+8 < WIDTH) begin
                assign stage5_G[i+8] = stage4_G[i+8];
                assign stage5_P[i+8] = stage4_P[i+8];
                assign stage5_G[i+9] = stage4_G[i+9];
                assign stage5_P[i+9] = stage4_P[i+9];
                assign stage5_G[i+10] = stage4_G[i+10];
                assign stage5_P[i+10] = stage4_P[i+10];
                assign stage5_G[i+11] = stage4_G[i+11];
                assign stage5_P[i+11] = stage4_P[i+11];
                assign stage5_G[i+12] = stage4_G[i+12];
                assign stage5_P[i+12] = stage4_P[i+12];
                assign stage5_G[i+13] = stage4_G[i+13];
                assign stage5_P[i+13] = stage4_P[i+13];
                assign stage5_G[i+14] = stage4_G[i+14];
                assign stage5_P[i+14] = stage4_P[i+14];
                assign stage5_G[i+15] = stage4_G[i+15];
                assign stage5_P[i+15] = stage4_P[i+15];
            end
        end
    endgenerate

    // Step 3: Sum and Carry-Out Calculation
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin : sum_calc
            assign Sum[i] = P[i] ^ C[i]; // Sum calculation
        end
    endgenerate

    assign Cout = C[WIDTH]; // Final carry-out

endmodule
// Define Gray Cell Module
module gray_cell (
    input  gin,
    input  pin,
    input  cin,
    output gout
);
    assign gout = gin | (pin & cin);
endmodule

// Define Black Cell Module
module black_cell (
    input  gin1, pin1,
    input  gin2, pin2,
    output gout, pout
);
    assign gout = gin1 | (pin1 & gin2);
    assign pout = pin1 & pin2;
endmodule

// Top-level Module: 32-bit Brent-Kung Adder
module bka_32bit (
    input  [31:0] A,
    input  [31:0] B,
    input         Cin,
    output [31:0] Sum,
    output        Cout
);

    // Step 1: Preprocessing Stage
    wire [31:0] G, P; // Generate and Propagate signals
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : gen_prop
            assign G[i] = A[i] & B[i];    // Compute the generate signals
            assign P[i] = A[i] ^ B[i];    // Compute the propagate signals
        end
    endgenerate

    // Step 2: Prefix Tree Stage
    wire [31:0] C; // Carry signals

    // Initialize carry for the first bit
    assign C[0] = Cin;

    // Complete Prefix Tree Logic
    wire [31:0] G_stage[0:4], P_stage[0:4]; // Intermediate stages
    // Initialize intermediate stages
    assign G_stage[0] = G;
    assign P_stage[0] = P;

    // Stage 1: Compute carries for the first level
    generate
        for (i = 1; i < 32; i = i + 2) begin : stage1
            gray_cell gc1 (.gin(G_stage[0][i]), .pin(P_stage[0][i]), .cin(G_stage[0][i-1]), .gout(G_stage[1][i]));
            assign P_stage[1][i] = P_stage[0][i] & P_stage[0][i-1];
        end
    endgenerate

    // Stage 2: Compute carries for the second level
    generate
        for (i = 3; i < 32; i = i + 4) begin : stage2
            black_cell bc2 (.gin1(G_stage[1][i]), .pin1(P_stage[1][i]), .gin2(G_stage[1][i-2]), .pin2(P_stage[1][i-2]), .gout(G_stage[2][i]), .pout(P_stage[2][i]));
        end
    endgenerate

    // Stage 3: Compute carries for the third level
    generate
        for (i = 7; i < 32; i = i + 8) begin : stage3
            black_cell bc3 (.gin1(G_stage[2][i]), .pin1(P_stage[2][i]), .gin2(G_stage[2][i-4]), .pin2(P_stage[2][i-4]), .gout(G_stage[3][i]), .pout(P_stage[3][i]));
        end
    endgenerate

    // Stage 4: Compute carries for the fourth level
    generate
        for (i = 15; i < 32; i = i + 16) begin : stage4
            black_cell bc4 (.gin1(G_stage[3][i]), .pin1(P_stage[3][i]), .gin2(G_stage[3][i-8]), .pin2(P_stage[3][i-8]), .gout(G_stage[4][i]), .pout(P_stage[4][i]));
        end
    endgenerate

    // Propagate the computed carries through all bits
    assign C[1] = G_stage[1][1] | (P_stage[1][1] & C[0]);
    assign C[3] = G_stage[2][3] | (P_stage[2][3] & C[1]);
    assign C[7] = G_stage[3][7] | (P_stage[3][7] & C[3]);
    assign C[15] = G_stage[4][15] | (P_stage[4][15] & C[7]);

    // Calculate final carries
    generate
        for (i = 1; i < 32; i = i + 1) begin : calculate_carry
            assign C[i] = (i == 1 || i == 3 || i == 7 || i == 15) ? C[i] : (G_stage[4][i] | (P_stage[4][i] & C[i-1]));
        end
    endgenerate

    // Step 3: Postprocessing Stage
    generate
        for (i = 0; i < 32; i = i + 1) begin : final_sum
            assign Sum[i] = P[i] ^ C[i]; // Compute the sum for each bit
        end
    endgenerate

    // Compute the final carry-out
    assign Cout = C[31];

endmodule
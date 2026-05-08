// Define the Black Cell Module
module BlackCell(
    input wire G1, P1, G2, P2,
    output wire G_out, P_out
);
    // Black Cell Logic
    assign G_out = G1 | (P1 & G2); // Generate output
    assign P_out = P1 & P2;        // Propagate output
endmodule

// Define the Gray Cell Module
module GrayCell(
    input wire G1, P1, G2,
    output wire G_out
);
    // Gray Cell Logic
    assign G_out = G1 | (P1 & G2); // Generate output
endmodule

// Main Brent-Kung 32-bit Adder Module
module bka_32bit (
    input  [31:0] A,
    input  [31:0] B,
    input         Cin,
    output [31:0] Sum,
    output        Cout
);

    // Step 1: Preprocessing - Initial Generate and Propagate Signals
    wire [31:0] G, P;
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : GP_GEN
            assign G[i] = A[i] & B[i];   // Initial Generate
            assign P[i] = A[i] ^ B[i];   // Initial Propagate
        end
    endgenerate

    // Step 2: Prefix Tree Construction - Intermediate Carries
    wire [31:0] Carry;
    wire [31:0] G_stage, P_stage;
    
    // Define intermediate wires for each level
    wire [31:0] G_level[0:4], P_level[0:4];

    // Initial stage
    assign G_level[0] = G;
    assign P_level[0] = P;

    // Prefix tree stages
    generate
        for (i = 0; i < 32; i = i + 1) begin : PREFIX_TREE

            // Stage 1
            if (i % 2 == 0 && i > 0) begin
                BlackCell BC1 (
                    .G1(G_level[0][i]), .P1(P_level[0][i]),
                    .G2(G_level[0][i-1]), .P2(P_level[0][i-1]),
                    .G_out(G_level[1][i]), .P_out(P_level[1][i])
                );
            end else begin
                assign G_level[1][i] = G_level[0][i];
                assign P_level[1][i] = P_level[0][i];
            end

            // Stage 2
            if (i % 4 == 0 && i > 1) begin
                BlackCell BC2 (
                    .G1(G_level[1][i]), .P1(P_level[1][i]),
                    .G2(G_level[1][i-2]), .P2(P_level[1][i-2]),
                    .G_out(G_level[2][i]), .P_out(P_level[2][i])
                );
            end else begin
                assign G_level[2][i] = G_level[1][i];
                assign P_level[2][i] = P_level[1][i];
            end

            // Stage 3
            if (i % 8 == 0 && i > 3) begin
                BlackCell BC3 (
                    .G1(G_level[2][i]), .P1(P_level[2][i]),
                    .G2(G_level[2][i-4]), .P2(P_level[2][i-4]),
                    .G_out(G_level[3][i]), .P_out(P_level[3][i])
                );
            end else begin
                assign G_level[3][i] = G_level[2][i];
                assign P_level[3][i] = P_level[2][i];
            end

            // Stage 4
            if (i % 16 == 0 && i > 7) begin
                BlackCell BC4 (
                    .G1(G_level[3][i]), .P1(P_level[3][i]),
                    .G2(G_level[3][i-8]), .P2(P_level[3][i-8]),
                    .G_out(G_level[4][i]), .P_out(P_level[4][i])
                );
            end else begin
                assign G_level[4][i] = G_level[3][i];
                assign P_level[4][i] = P_level[3][i];
            end
        end
    endgenerate

    // Handling final carries and sum
    assign Carry[0] = Cin;
    generate
        for (i = 1; i < 32; i = i + 1) begin : FINAL_CARRY
            assign Carry[i] = G_level[4][i-1] | (P_level[4][i-1] & Carry[i-1]);
        end
    endgenerate

    // Step 3: Postprocessing - Compute Sum and Cout
    assign Cout = G_level[4][31] | (P_level[4][31] & Carry[31]);
    generate
        for (i = 0; i < 32; i = i + 1) begin : SUM_GEN
            assign Sum[i] = P[i] ^ Carry[i];
        end
    endgenerate

endmodule
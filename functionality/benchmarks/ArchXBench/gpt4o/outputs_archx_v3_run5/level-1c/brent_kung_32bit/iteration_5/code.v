// Brent-Kung Adder - 32-bit Implementation

// Black Cell Module
module black_cell (
    input  wire Gin,
    input  wire Pin,
    input  wire Gprev,
    input  wire Pprev,
    output wire Gout,
    output wire Pout
);
    // Black cell logic
    assign Gout = Gin | (Pin & Gprev);
    assign Pout = Pin & Pprev;
endmodule

// Gray Cell Module
module gray_cell (
    input  wire Gin,
    input  wire Pin,
    input  wire Gprev,
    output wire Gout
);
    // Gray cell logic
    assign Gout = Gin | (Pin & Gprev);
endmodule

// 32-bit Brent-Kung Adder Module
module bka_32bit (
    input  wire [31:0] A,
    input  wire [31:0] B,
    input  wire        Cin,
    output wire [31:0] Sum,
    output wire        Cout
);

    // Step 2: Preprocessing Stage - Compute Generate and Propagate Signals
    wire [31:0] G, P;
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin: pre_proc
            assign G[i] = A[i] & B[i]; // Generate
            assign P[i] = A[i] ^ B[i]; // Propagate
        end
    endgenerate

    // Step 3: Prefix Tree Construction
    // Declare wires for the prefix tree
    wire [31:0] G_stage[5:0], P_stage[5:0];

    // Initial stage: Directly assign G and P
    assign G_stage[0] = G;
    assign P_stage[0] = P;

    // Construct the Brent-Kung Tree using black and gray cells
    generate
        for (i = 0; i < 32; i = i + 1) begin: bk_tree
            if (i < 31) begin
                // Use gray cells for initial connections
                gray_cell gray_1(
                    .Gin(G_stage[0][i + 1]),
                    .Pin(P_stage[0][i + 1]),
                    .Gprev(G_stage[0][i]),
                    .Gout(G_stage[1][i + 1])
                );
            end
            if ((i % 2 == 1) && (i + 2 < 32)) begin
                // Stage 2
                black_cell black_2(
                    .Gin(G_stage[1][i + 2]),
                    .Pin(P_stage[1][i + 2]),
                    .Gprev(G_stage[1][i]),
                    .Pprev(P_stage[1][i]),
                    .Gout(G_stage[2][i + 2]),
                    .Pout(P_stage[2][i + 2])
                );
            end
            if ((i % 4 == 3) && (i + 4 < 32)) begin
                // Stage 3
                black_cell black_3(
                    .Gin(G_stage[2][i + 4]),
                    .Pin(P_stage[2][i + 4]),
                    .Gprev(G_stage[2][i]),
                    .Pprev(P_stage[2][i]),
                    .Gout(G_stage[3][i + 4]),
                    .Pout(P_stage[3][i + 4])
                );
            end
            if ((i % 8 == 7) && (i + 8 < 32)) begin
                // Stage 4
                black_cell black_4(
                    .Gin(G_stage[3][i + 8]),
                    .Pin(P_stage[3][i + 8]),
                    .Gprev(G_stage[3][i]),
                    .Pprev(P_stage[3][i]),
                    .Gout(G_stage[4][i + 8]),
                    .Pout(P_stage[4][i + 8])
                );
            end
            if ((i % 16 == 15) && (i + 16 < 32)) begin
                // Stage 5
                black_cell black_5(
                    .Gin(G_stage[4][i + 16]),
                    .Pin(P_stage[4][i + 16]),
                    .Gprev(G_stage[4][i]),
                    .Pprev(P_stage[4][i]),
                    .Gout(G_stage[5][i + 16]),
                    .Pout(P_stage[5][i + 16])
                );
            end
        end
    endgenerate

    // Step 4: Postprocessing Stage - Calculate Sum and Carry-out
    wire [31:0] Carry;
    assign Carry[0] = Cin; // Initial carry-in

    // Correctly compute the carry chain and sum
    generate
        for (i = 0; i < 32; i = i + 1) begin: sum_calc
            if (i > 0) begin
                assign Carry[i] = G_stage[5][i - 1] | (P_stage[5][i - 1] & Carry[i - 1]);
            end
            assign Sum[i] = P[i] ^ Carry[i];
        end
    endgenerate

    assign Cout = Carry[31]; // Final Carry-out

endmodule
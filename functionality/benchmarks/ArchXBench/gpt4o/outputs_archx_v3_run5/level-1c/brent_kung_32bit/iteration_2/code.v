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
        for (i = 0; i < 31; i = i + 1) begin: bk_tree
            if (i == 0) begin
                // Stage 1
                gray_cell gray_1(G_stage[0][1], P_stage[0][1], G_stage[0][0], G_stage[1][1]);
                assign G_stage[1][0] = G_stage[0][0];
                assign P_stage[1][0] = P_stage[0][0];
            end else if (i % 2 == 1) begin
                // Stage 2, 4, 6, etc.
                black_cell black_2(G_stage[0][i + 1], P_stage[0][i + 1], G_stage[0][i], P_stage[0][i], G_stage[1][i + 1], P_stage[1][i + 1]);
            end else if (i % 4 == 2) begin
                // Stage 3, 7, etc.
                if (i + 2 < 32) begin // Ensure not to exceed 31
                    black_cell black_3(G_stage[1][i + 2], P_stage[1][i + 2], G_stage[1][i], P_stage[1][i], G_stage[2][i + 2], P_stage[2][i + 2]);
                end
            end else if (i % 8 == 6) begin
                // Stage 4, etc.
                if (i + 4 < 32) begin // Ensure not to exceed 31
                    black_cell black_4(G_stage[2][i + 4], P_stage[2][i + 4], G_stage[2][i], P_stage[2][i], G_stage[3][i + 4], P_stage[3][i + 4]);
                end
            end else if (i % 16 == 14) begin
                // Stage 5, etc.
                if (i + 8 < 32) begin // Ensure not to exceed 31
                    black_cell black_5(G_stage[3][i + 8], P_stage[3][i + 8], G_stage[3][i], P_stage[3][i], G_stage[4][i + 8], P_stage[4][i + 8]);
                end
            end else if (i % 32 == 30) begin
                // Stage 6, etc.
                if (i + 16 < 32) begin // Ensure not to exceed 31
                    black_cell black_6(G_stage[4][i + 16], P_stage[4][i + 16], G_stage[4][i], P_stage[4][i], G_stage[5][i + 16], P_stage[5][i + 16]);
                end
            end
        end
    endgenerate

    // Step 4: Postprocessing Stage - Calculate Sum and Carry-out
    wire [31:0] Carry;
    assign Carry[0] = Cin; // Initial carry-in

    // Ensure proper carry propagation and initialization
    generate
        for (i = 0; i < 32; i = i + 1) begin: sum_calc
            assign Sum[i] = P[i] ^ Carry[i];
            if (i < 31) begin
                // Fixed: Proper carry propagation logic
                assign Carry[i + 1] = G_stage[5][i] | (P_stage[5][i] & Carry[i]);
            end
        end
    endgenerate

    assign Cout = Carry[31]; // Final Carry-out

endmodule
// Define the Gray Cell Module
module gray_cell(
    input wire Gi, Gj,
    output wire Gout
);
    // Gray Cell Logic: Gout = Gi | Gj
    assign Gout = Gi | Gj;
endmodule

// Define the Black Cell Module
module black_cell(
    input wire Gi, Pi, Gj, Pj,
    output wire Gout, Pout
);
    // Black Cell Logic: Gout = Gi | (Pi & Gj), Pout = Pi & Pj
    assign Gout = Gi | (Pi & Gj);
    assign Pout = Pi & Pj;
endmodule

// Define the 32-bit Kogge-Stone Adder Module
module ksa_32bit(
    input  [31:0] A,    // 32-bit operand A
    input  [31:0] B,    // 32-bit operand B
    input         Cin,  // Carry-in
    output [31:0] Sum,  // 32-bit sum output
    output        Cout  // Carry-out
);

    // Step 2: Generate and Propagate Signal Computation
    wire [31:0] G, P; // Generate and Propagate signals for each bit
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : gen_prop_compute
            assign G[i] = A[i] & B[i];  // Generate
            assign P[i] = A[i] ^ B[i];  // Propagate
        end
    endgenerate

    // Step 3: Initialize Prefix Tree Structure
    wire [31:0] C; // Carry signals
    assign C[0] = Cin; // Initial carry-in

    // Step 4: Implement Prefix Stages using Prefix Tree
    wire [31:0] G_stage[0:5], P_stage[0:5];
    assign G_stage[0] = G;
    assign P_stage[0] = P;

    // Prefix Tree Stages
    generate
        for (i = 1; i <= 5; i = i + 1) begin : prefix_stages
            genvar j;  // Declare j as a genvar for the inner loop
            for (j = 0; j < 32; j = j + 1) begin : prefix_cells
                if (j >= (1 << (i-1))) begin
                    black_cell bc (
                        .Gi(G_stage[i-1][j]),
                        .Pi(P_stage[i-1][j]),
                        .Gj(G_stage[i-1][j-(1 << (i-1))]),
                        .Pj(P_stage[i-1][j-(1 << (i-1))]),
                        .Gout(G_stage[i][j]),
                        .Pout(P_stage[i][j])
                    );
                end else begin
                    assign G_stage[i][j] = G_stage[i-1][j];
                    assign P_stage[i][j] = P_stage[i-1][j];
                end
            end
        end
    endgenerate

    // Step 5: Compute Final Carry and Sum
    assign Cout = G_stage[5][31] | (P_stage[5][31] & C[31]); // Final carry-out fix: use final carry from C[31]
    assign Sum = P ^ C; // Sum computation using final carry

    // Carry Propagation Logic
    generate
        for (i = 1; i < 32; i = i + 1) begin : carry_propagation
            assign C[i] = G_stage[5][i-1] | (P_stage[5][i-1] & C[i-1]);
        end
    endgenerate

endmodule
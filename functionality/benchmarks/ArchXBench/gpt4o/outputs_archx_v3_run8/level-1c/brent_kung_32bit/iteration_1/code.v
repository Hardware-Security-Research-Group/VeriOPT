// Define the black cell module for the Brent-Kung Adder
module black_cell (
    input  G_in1, P_in1, G_in2, P_in2,
    output G_out, P_out
);
    // Black Cell Logic
    assign G_out = G_in1 | (P_in1 & G_in2);
    assign P_out = P_in1 & P_in2;
endmodule

// Define the gray cell module for the Brent-Kung Adder
module gray_cell (
    input  G_in1, P_in1, G_in2,
    output G_out
);
    // Gray Cell Logic
    assign G_out = G_in1 | (P_in1 & G_in2);
endmodule

// Main module for 32-bit Brent-Kung Adder
module bka_32bit (
    input  [31:0] A,     // 32-bit operand A
    input  [31:0] B,     // 32-bit operand B
    input         Cin,   // Carry-in
    output [31:0] Sum,   // 32-bit Sum output
    output        Cout   // Carry-out
);

    // Internal Signals for Generate, Propagate, and Carry
    wire [31:0] G, P;
    wire [32:0] C; // 33 bits to accommodate carry-out

    // Preprocessing Stage
    // Initialize Generate and Propagate Signals
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : gen_prop
            assign G[i] = A[i] & B[i]; // Generate signal
            assign P[i] = A[i] ^ B[i]; // Propagate signal
        end
    endgenerate

    // Initialize carry-in
    assign C[0] = Cin;

    // Updated: Carry Propagation through Full Prefix Tree
    // Define wires for intermediate stages
    wire [31:0] G_stage[0:4], P_stage[0:4];

    // Stage 0: Initial G and P
    assign G_stage[0] = G;
    assign P_stage[0] = P;

    // Corrected: Stage 1 through 5 of prefix tree
    generate
        for (i = 0; i < 16; i = i + 1) begin : stage1
            black_cell bc1 (
                .G_in1(G_stage[0][2*i+1]), .P_in1(P_stage[0][2*i+1]),
                .G_in2(G_stage[0][2*i]), .P_in2(P_stage[0][2*i]),
                .G_out(G_stage[1][i]), .P_out(P_stage[1][i])
            );
        end
    endgenerate

    generate
        for (i = 0; i < 8; i = i + 1) begin : stage2
            black_cell bc2 (
                .G_in1(G_stage[1][2*i+1]), .P_in1(P_stage[1][2*i+1]),
                .G_in2(G_stage[1][2*i]), .P_in2(P_stage[1][2*i]),
                .G_out(G_stage[2][i]), .P_out(P_stage[2][i])
            );
        end
    endgenerate

    generate
        for (i = 0; i < 4; i = i + 1) begin : stage3
            black_cell bc3 (
                .G_in1(G_stage[2][2*i+1]), .P_in1(P_stage[2][2*i+1]),
                .G_in2(G_stage[2][2*i]), .P_in2(P_stage[2][2*i]),
                .G_out(G_stage[3][i]), .P_out(P_stage[3][i])
            );
        end
    endgenerate

    generate
        for (i = 0; i < 2; i = i + 1) begin : stage4
            black_cell bc4 (
                .G_in1(G_stage[3][2*i+1]), .P_in1(P_stage[3][2*i+1]),
                .G_in2(G_stage[3][2*i]), .P_in2(P_stage[3][2*i]),
                .G_out(G_stage[4][i]), .P_out(P_stage[4][i])
            );
        end
    endgenerate

    // Final stage for carry-out using gray cell
    gray_cell gc5 (
        .G_in1(G_stage[4][1]), .P_in1(P_stage[4][1]),
        .G_in2(G_stage[4][0]),
        .G_out(C[32])
    );

    // Compute intermediate carries
    assign C[1] = G_stage[0][0] | (P_stage[0][0] & C[0]);

    // Propagate carries through tree
    generate
        for (i = 1; i < 32; i = i + 1) begin : carry_propagate
            assign C[i+1] = G_stage[0][i] | (P_stage[0][i] & C[i]);
        end
    endgenerate

    // Postprocessing Stage
    // Compute Sum
    generate
        for (i = 0; i < 32; i = i + 1) begin : sum_calc
            assign Sum[i] = P[i] ^ C[i];
        end
    endgenerate

    // Compute final carry-out
    assign Cout = C[32];

endmodule
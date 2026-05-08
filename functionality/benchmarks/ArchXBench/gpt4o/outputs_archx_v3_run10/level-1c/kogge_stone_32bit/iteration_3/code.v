// Define the Black Cell module for Kogge-Stone Adder
module black_cell(
    input wire Gi, Pi, Gj, Pj,  // Fixed: Included Pj in the input ports
    output wire G_out, P_out
);
    // Black cell logic: generate new G and P
    assign G_out = Gi | (Pi & Gj);
    assign P_out = Pi & Pj;  // Fixed: Correct usage of Pj
endmodule

// Define the Gray Cell module for Kogge-Stone Adder
module gray_cell(
    input wire Gi, Pi, Gj,
    output wire G_out
);
    // Gray cell logic: generate new G
    assign G_out = Gi | (Pi & Gj);
endmodule

// Main Kogge-Stone Adder module
module ksa_32bit (
    input  [31:0] A,    // Operand A
    input  [31:0] B,    // Operand B
    input         Cin,  // Carry-in
    output [31:0] Sum,  // Sum output
    output        Cout  // Carry-out
);

    // Step 2: Calculate Generate (G) and Propagate (P) signals for each bit
    wire [31:0] G, P;
    genvar i;  // Declare i as a genvar for generate loops
    generate
        for (i = 0; i < 32; i = i + 1) begin
            assign G[i] = A[i] & B[i];
            assign P[i] = A[i] ^ B[i];
        end
    endgenerate

    // Intermediate wires for carry signals at each stage
    wire [31:0] C; // Final carries
    wire [31:0] G_stage[0:5], P_stage[0:5];

    // Step 3 & 4: Implement prefix tree structure
    // Initial stage: Connect initial G and P to the first stage
    assign G_stage[0] = G;
    assign P_stage[0] = P;

    // Define the prefix stages
    generate
        genvar j;  // Declare j as a genvar for generate loops
        for (i = 0; i < 5; i = i + 1) begin : prefix_stages
            for (j = 0; j < 32; j = j + 1) begin : stage_logic
                if (j < (1 << i)) begin
                    // If within the range, propagate as is
                    assign G_stage[i+1][j] = G_stage[i][j];
                    assign P_stage[i+1][j] = P_stage[i][j];
                end else begin
                    // Use black cell for combining G and P
                    black_cell bc (
                        .Gi(G_stage[i][j]),
                        .Pi(P_stage[i][j]),
                        .Gj(G_stage[i][j - (1 << i)]),
                        .Pj(P_stage[i][j - (1 << i)]),  // Fixed: Pass Pj to black_cell
                        .G_out(G_stage[i+1][j]),
                        .P_out(P_stage[i+1][j])
                    );
                end
            end
        end
    endgenerate

    // Step 5 & 6: Compute final carries and sums
    assign C[0] = Cin;
    generate
        for (i = 1; i < 32; i = i + 1) begin
            assign C[i] = G_stage[5][i-1] | (P_stage[5][i-1] & C[i-1]);
        end
    endgenerate

    // Step 7: Compute sum and carry-out
    assign Sum = P ^ C;
    assign Cout = G_stage[5][31] | (P_stage[5][31] & C[31]);

endmodule
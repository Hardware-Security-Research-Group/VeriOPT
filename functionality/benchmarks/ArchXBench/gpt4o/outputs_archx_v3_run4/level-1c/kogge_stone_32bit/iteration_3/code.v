// Corrected Kogge-Stone Adder Implementation
// Module: ksa_32bit
// Implements a 32-bit Kogge-Stone Adder with a carry-in

// Fix: Ensure correct logic in Black Cell
module black_cell(input Gi_j, Pi_j, Gi_k, Pi_k, output G_out, P_out);
    assign G_out = Gi_j | (Pi_j & Gi_k); // Corrected Generate signal
    assign P_out = Pi_j & Pi_k;          // Corrected Propagate signal
endmodule

// Fix: Ensure correct logic in Gray Cell
module gray_cell(input Gi_j, Pi_j, Gi_k, output G_out);
    assign G_out = Gi_j | (Pi_j & Gi_k); // Corrected Generate signal
endmodule

// Main Kogge-Stone Adder Module
module ksa_32bit (
    input  [31:0] A,       // Input operand A
    input  [31:0] B,       // Input operand B
    input         Cin,     // Carry-in signal
    output [31:0] Sum,     // Sum output
    output        Cout     // Carry-out signal
);

    // Step 2: Generate and Propagate Signals
    wire [31:0] G; // Generate signals
    wire [31:0] P; // Propagate signals
    generate
        genvar i;
        for (i = 0; i < 32; i = i + 1) begin
            assign G[i] = A[i] & B[i]; // Generate signal for bit i
            assign P[i] = A[i] | B[i]; // Propagate signal for bit i
        end
    endgenerate
    
    // Step 3: Implement the Prefix Tree (Kogge-Stone Structure)
    wire [31:0] C; // Carry signals
    assign C[0] = Cin; // Initial carry-in

    // Fix: Ensure correct propagation in prefix tree stages
    // Stage 1
    wire [31:0] G1, P1;
    generate
        for (i = 0; i < 32; i = i + 1) begin
            if (i == 0) begin
                assign G1[i] = G[i];
                assign P1[i] = P[i];
            end else begin
                black_cell bc1(G[i], P[i], G[i-1], P[i-1], G1[i], P1[i]);
            end
        end
    endgenerate
    
    // Stage 2
    wire [31:0] G2, P2;
    generate
        for (i = 0; i < 32; i = i + 1) begin
            if (i < 2) begin
                assign G2[i] = G1[i];
                assign P2[i] = P1[i];
            end else begin
                black_cell bc2(G1[i], P1[i], G1[i-2], P1[i-2], G2[i], P2[i]);
            end
        end
    endgenerate

    // Stage 3
    wire [31:0] G3, P3;
    generate
        for (i = 0; i < 32; i = i + 1) begin
            if (i < 4) begin
                assign G3[i] = G2[i];
                assign P3[i] = P2[i];
            end else begin
                black_cell bc3(G2[i], P2[i], G2[i-4], P2[i-4], G3[i], P3[i]);
            end
        end
    endgenerate

    // Stage 4
    wire [31:0] G4, P4;
    generate
        for (i = 0; i < 32; i = i + 1) begin
            if (i < 8) begin
                assign G4[i] = G3[i];
                assign P4[i] = P3[i];
            end else begin
                black_cell bc4(G3[i], P3[i], G3[i-8], P3[i-8], G4[i], P4[i]);
            end
        end
    endgenerate

    // Stage 5
    wire [31:0] G5;
    generate
        for (i = 0; i < 32; i = i + 1) begin
            if (i < 16) begin
                assign G5[i] = G4[i];
            end else begin
                gray_cell gc5(G4[i], P4[i], G4[i-16], G5[i]);
            end
        end
    endgenerate

    // Step 4: Calculate the Sum and Final Carry-Out
    assign Cout = G5[31]; // Final carry-out

    // Fix: Correct Sum calculation by using the correct carry signals
    assign Sum[0] = P[0] ^ Cin; // Calculate sum for bit 0
    generate
        for (i = 1; i < 32; i = i + 1) begin
            assign Sum[i] = P[i] ^ G5[i-1]; // Calculate sum for bit i
        end
    endgenerate

endmodule
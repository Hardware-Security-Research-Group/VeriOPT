// Corrected Kogge-Stone Adder (KSA) Implementation

// Gray Cell Module
module gray_cell (
    input Gi_k, Pi_k, // Inputs from previous stage
    input Gi_j, // Input from the same stage
    output Go // Output generate signal
);
    // Fix: Ensure proper logic for gray cell
    assign Go = Gi_k | (Pi_k & Gi_j);
endmodule

// Black Cell Module
module black_cell (
    input Gi_k, Pi_k, // Inputs from previous stage
    input Gi_j, Pi_j, // Inputs from the same stage
    output Go, Po // Output generate and propagate signals
);
    // Fix: Ensure proper logic for black cell
    assign Go = Gi_k | (Pi_k & Gi_j);
    assign Po = Pi_k & Pi_j;
endmodule

// 32-bit Kogge-Stone Adder Module
module ksa_32bit (
    input  [31:0] A,
    input  [31:0] B,
    input         Cin,
    output [31:0] Sum,
    output        Cout
);
    // Step 2: Generate and Propagate Signals
    wire [31:0] G, P;
    assign G = A & B;
    assign P = A ^ B;

    // Initialize Intermediate wires for the prefix tree
    wire [31:0] G_stage[0:5];
    wire [31:0] P_stage[0:5];

    // Initial stage: Directly use G and P
    assign G_stage[0] = G;
    assign P_stage[0] = P;

    // Step 3: Prefix Tree Implementation
    // Step 4: Prefix Tree Stages
    generate
        genvar i;
        // Stage 1
        for (i = 1; i < 32; i = i + 1) begin
            if (i == 1) begin
                gray_cell stage1_gc (G_stage[0][i-1], P_stage[0][i-1], G_stage[0][i], G_stage[1][i]);
            end else begin
                black_cell stage1_bc (G_stage[0][i-1], P_stage[0][i-1], G_stage[0][i], P_stage[0][i], G_stage[1][i], P_stage[1][i]);
            end
        end
        
        // Stage 2
        for (i = 2; i < 32; i = i + 1) begin
            if (i < 4) begin
                gray_cell stage2_gc (G_stage[1][i-2], P_stage[1][i-2], G_stage[1][i], G_stage[2][i]);
            end else begin
                black_cell stage2_bc (G_stage[1][i-2], P_stage[1][i-2], G_stage[1][i], P_stage[1][i], G_stage[2][i], P_stage[2][i]);
            end
        end
        
        // Stage 3
        for (i = 4; i < 32; i = i + 1) begin
            if (i < 8) begin
                gray_cell stage3_gc (G_stage[2][i-4], P_stage[2][i-4], G_stage[2][i], G_stage[3][i]);
            end else begin
                black_cell stage3_bc (G_stage[2][i-4], P_stage[2][i-4], G_stage[2][i], P_stage[2][i], G_stage[3][i], P_stage[3][i]);
            end
        end
        
        // Stage 4
        for (i = 8; i < 32; i = i + 1) begin
            if (i < 16) begin
                gray_cell stage4_gc (G_stage[3][i-8], P_stage[3][i-8], G_stage[3][i], G_stage[4][i]);
            end else begin
                black_cell stage4_bc (G_stage[3][i-8], P_stage[3][i-8], G_stage[3][i], P_stage[3][i], G_stage[4][i], P_stage[4][i]);
            end
        end
        
        // Stage 5
        for (i = 16; i < 32; i = i + 1) begin
            gray_cell stage5_gc (G_stage[4][i-16], P_stage[4][i-16], G_stage[4][i], G_stage[5][i]);
        end
    endgenerate

    // Step 5: Carry Computation
    wire [31:0] Carry;
    assign Carry[0] = Cin;
    
    // Fix: Correctly propagate carry through the first bit
    assign Carry[1] = G_stage[0][0] | (P_stage[0][0] & Cin);

    // Fix: Correctly propagate carry signals through all stages
    assign Carry[31:1] = G_stage[5][31:1];

    // Step 6: Sum Calculation
    assign Sum = P ^ Carry;

    // Fix: Correctly assign final carry-out
    assign Cout = Carry[31];

endmodule
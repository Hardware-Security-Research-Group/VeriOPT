// Define Black Cell module for the prefix tree
module black_cell(
    input wire G1, P1, G0, P0,
    output wire Gout, Pout
);
    assign Gout = G1 | (P1 & G0); // Black cell generates a carry
    assign Pout = P1 & P0;        // Black cell propagates the carry
endmodule

// Define Gray Cell module for the prefix tree
module gray_cell(
    input wire G1, P1, G0,
    output wire Gout
);
    assign Gout = G1 | (P1 & G0); // Gray cell only generates a carry
endmodule

// Main module for the 32-bit Brent-Kung Adder
module bka_32bit (
    input  [31:0] A,
    input  [31:0] B,
    input         Cin,
    output [31:0] Sum,
    output        Cout
);

    // Step 1: Preprocessing Stage
    wire [31:0] G, P;
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : gen_preprocess
            assign G[i] = A[i] & B[i];  // Generate signal
            assign P[i] = A[i] | B[i];  // Propagate signal
        end
    endgenerate

    // Step 2: Prefix Tree Construction
    wire [31:0] carry; // Intermediate carry signals
    wire [31:0] G_stage [0:4]; // Generate signals at each stage
    wire [31:0] P_stage [0:4]; // Propagate signals at each stage

    // Initial assignments for stage 0
    assign G_stage[0] = G;
    assign P_stage[0] = P;

    // Prefix tree logic
    generate
        for (i = 0; i < 32; i = i + 1) begin : prefix_tree
            if (i == 0) begin
                assign carry[i] = Cin; // Initial carry-in
            end else if (i == 1) begin
                gray_cell gray_inst (.G1(G_stage[0][i]), .P1(P_stage[0][i]), .G0(Cin), .Gout(carry[i]));
            end else begin
                black_cell black_inst (.G1(G_stage[0][i]), .P1(P_stage[0][i]), .G0(G_stage[0][i-1]), .P0(P_stage[0][i-1]), .Gout(G_stage[1][i]), .Pout(P_stage[1][i]));
                gray_cell gray_inst (.G1(G_stage[1][i]), .P1(P_stage[1][i]), .G0(carry[i-1]), .Gout(carry[i]));
            end
        end
    endgenerate

    // Step 3: Postprocessing Stage
    generate
        for (i = 0; i < 32; i = i + 1) begin : postprocess
            assign Sum[i] = P[i] ^ carry[i]; // Sum calculation
        end
    endgenerate
    assign Cout = carry[31]; // Final carry-out

endmodule
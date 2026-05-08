// Step 1: Define the 16-bit CLA Block
module cla_16bit (
    input [16:1] A,          // 16-bit input operand A
    input [16:1] B,          // 16-bit input operand B
    input Cin,               // Carry-in
    output [16:1] Sum,       // 16-bit output sum
    output Cout,             // Carry-out
    output P,                // Propagate
    output G                 // Generate
);
    wire [16:0] carry;       // Internal carry signals
    wire [16:1] P_local;     // Propagate signals for each bit
    wire [16:1] G_local;     // Generate signals for each bit

    // Assign initial carry-in
    assign carry[0] = Cin;

    // Generate and propagate signals
    genvar i;
    generate
        for (i = 1; i <= 16; i = i + 1) begin
            assign G_local[i] = A[i] & B[i];
            assign P_local[i] = A[i] ^ B[i];
            assign carry[i] = G_local[i] | (P_local[i] & carry[i-1]);
            assign Sum[i] = P_local[i] ^ carry[i-1];
        end
    endgenerate

    // Calculate block propagate and generate
    assign P = &P_local; // Block propagate if all propagate
    assign G = carry[16]; // Block generate as the last carry
    assign Cout = carry[16]; // Output the last carry as Cout
endmodule

// Step 2: Design the Top Module `adder_32bit`
module adder_32bit (
    input [32:1] A,          // 32-bit input operand A
    input [32:1] B,          // 32-bit input operand B
    output [32:1] S,         // 32-bit output sum
    output C32               // Carry-out
);

    wire Cout1, Cout2;       // Carry outputs from 16-bit CLA blocks
    wire P1, G1, P2, G2;     // Propagate and generate for each 16-bit block

    // Instantiate the first 16-bit CLA block for lower bits
    cla_16bit cla_lower (
        .A(A[16:1]),
        .B(B[16:1]),
        .Cin(1'b0),
        .Sum(S[16:1]),
        .Cout(Cout1),
        .P(P1),
        .G(G1)
    );

    // Instantiate the second 16-bit CLA block for upper bits
    cla_16bit cla_upper (
        .A(A[32:17]),
        .B(B[32:17]),
        .Cin(Cout1),
        .Sum(S[32:17]),
        .Cout(C32),
        .P(P2),
        .G(G2)
    );

endmodule
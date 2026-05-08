// Step 2: Define a 16-bit Carry-Lookahead Adder module
module cla_16bit (
    input [16:1] A,
    input [16:1] B,
    input Cin,
    output [16:1] S,
    output Cout
);
    wire [16:0] carry; // Internal carry wires
    wire [16:1] P, G;  // Propagate and Generate signals

    // Initial carry-in
    assign carry[0] = Cin;

    // Step 3: Internal logic for 16-bit CLA
    genvar i;
    generate
        for (i = 1; i <= 16; i = i + 1) begin : cla_logic
            // Propagate and Generate calculations
            assign P[i] = A[i] ^ B[i];
            assign G[i] = A[i] & B[i];
            // Carry calculation
            assign carry[i] = G[i] | (P[i] & carry[i-1]);
            // Sum calculation
            assign S[i] = P[i] ^ carry[i-1];
        end
    endgenerate

    // Final carry-out
    assign Cout = carry[16];
endmodule

// Step 1: Define the Top Module
module adder_32bit (
    input [32:1] A,
    input [32:1] B,
    output [32:1] S,
    output C32
);
    wire C16; // Intermediate carry between 16-bit CLA blocks

    // Step 4: Instantiate Two 16-bit CLA Blocks
    cla_16bit lower_cla (
        .A(A[16:1]),
        .B(B[16:1]),
        .Cin(1'b0),        // Initial carry-in for the lower 16 bits
        .S(S[16:1]),
        .Cout(C16)         // Carry-out from the lower 16 bits
    );

    cla_16bit upper_cla (
        .A(A[32:17]),
        .B(B[32:17]),
        .Cin(C16),         // Carry-in from the lower CLA block
        .S(S[32:17]),
        .Cout(C32)         // Final carry-out for the 32-bit adder
    );
endmodule
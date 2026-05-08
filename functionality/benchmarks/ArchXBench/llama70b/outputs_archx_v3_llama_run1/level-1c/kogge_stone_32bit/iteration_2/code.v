// Define the gp_signals module to compute generate (G) and propagate (P) signals
module gp_signals(
    input  [31:0] A,
    input  [31:0] B,
    output [31:0] G,
    output [31:0] P
);
    // Compute G and P signals
    assign G = A & B; // Fix: Correctly compute G signals
    assign P = A | B; // Fix: Correctly compute P signals
endmodule

// Define the prefix_cell module to perform prefix computation
module prefix_cell(
    input  G,
    input  P,
    input  Cin,
    output Cout
);
    // Compute carry-out signal
    assign Cout = G | (P & Cin); // Fix: Correctly compute carry-out signal
endmodule

// Define the prefix_stage module to perform prefix computation for a stage
module prefix_stage(
    input  [31:0] G,
    input  [31:0] P,
    input         Cin,
    output [31:0] Cout
);
    // Compute carry-out signals for each bit position
    wire [31:0] Cout_int;
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin
            prefix_cell prefix_cell_i(
                .G(G[i]),
                .P(P[i]),
                .Cin(Cin),
                .Cout(Cout_int[i])
            );
        end
    endgenerate
    assign Cout = Cout_int; // Fix: Correctly assign Cout
endmodule

// Define the sum_bits module to compute sum bits
module sum_bits(
    input  [31:0] A,
    input  [31:0] B,
    input         Cin,
    output [31:0] Sum
);
    // Compute sum bits
    assign Sum = A ^ B ^ Cin; // Fix: Correctly compute sum bits
endmodule

// Define the final_cout module to compute final carry-out signal
module final_cout(
    input  [31:0] G,
    input  [31:0] P,
    input         Cin,
    output Cout
);
    // Compute final carry-out signal
    assign Cout = G[31] | (P[31] & Cin); // Fix: Correctly compute final carry-out signal
endmodule

// Define the ksa_32bit module
module ksa_32bit(
    input  [31:0] A,
    input  [31:0] B,
    input         Cin,
    output [31:0] Sum,
    output        Cout
);
    // Compute G and P signals
    wire [31:0] G;
    wire [31:0] P;
    gp_signals gp_signals_i(
        .A(A),
        .B(B),
        .G(G),
        .P(P)
    );

    // Compute carry-out signals for each bit position
    wire [31:0] Cout_int;
    prefix_stage prefix_stage_i(
        .G(G),
        .P(P),
        .Cin(Cin),
        .Cout(Cout_int)
    );

    // Compute sum bits
    wire [31:0] Sum_int;
    sum_bits sum_bits_i(
        .A(A),
        .B(B),
        .Cin(Cout_int[31]), // Fix: Use Cout_int[31] as Cin for sum_bits
        .Sum(Sum_int)
    );

    // Compute final carry-out signal
    assign Cout = Cout_int[31]; // Fix: Use Cout_int[31] as Cout

    // Fix: Assign Sum_int to Sum
    assign Sum = Sum_int;

    // Fix: Add debugging statements
    initial begin
        $display("KSA: A = %h, B = %h, Cin = %b", A, B, Cin);
        $display("KSA: G = %h, P = %h", G, P);
        $display("KSA: Cout_int = %h", Cout_int);
        $display("KSA: Sum_int = %h", Sum_int);
        $display("KSA: Cout = %b", Cout);
        $display("KSA: Sum = %h", Sum);
    end
endmodule
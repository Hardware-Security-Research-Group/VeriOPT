module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out,
    output out_n
);

    // Declare internal wires for connecting the gates
    wire wire1; // Output of the first AND gate
    wire wire2; // Output of the second AND gate

    // First Layer - AND Gates
    // AND Gate 1: Connect inputs a and b
    assign wire1 = a & b;

    // AND Gate 2: Connect inputs c and d
    assign wire2 = c & d;

    // Second Layer - OR Gate
    // OR Gate: Connect outputs of AND gates (wire1 and wire2)
    assign out = wire1 | wire2;

    // NOT Gate for Inverted Output
    // NOT Gate: Invert the 'out' signal
    assign out_n = ~out;

endmodule
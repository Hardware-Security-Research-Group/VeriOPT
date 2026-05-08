// NOT gate module for inversion
module not_gate (
    input  in,
    output out
);
    assign out = ~in;
endmodule

// AND gate module for conjunction
module and_gate (
    input  a, b, c,
    output out
);
    assign out = a & b & c;
endmodule

// 2-to-4 Decoder with enable
module decoder_2to4 (
    input  [1:0] in,       // 2-bit binary input
    input        enable,   // Enable signal
    output [3:0] out       // 4-bit one-hot output
);

    // Step 2: Internal Signal Declaration
    wire in_not_0; // Wire for inverted in[0]
    wire in_not_1; // Wire for inverted in[1]

    // Step 3: Instantiate NOT Gates
    not_gate u_not0 (
        .in(in[0]),
        .out(in_not_0)
    );

    not_gate u_not1 (
        .in(in[1]),
        .out(in_not_1)
    );

    // Step 4: Instantiate AND Gates for Output Logic
    and_gate u_and0 (
        .a(in_not_1),
        .b(in_not_0),
        .c(enable),
        .out(out[0])
    );

    and_gate u_and1 (
        .a(in_not_1),
        .b(in[0]),
        .c(enable),
        .out(out[1])
    );

    and_gate u_and2 (
        .a(in[1]),
        .b(in_not_0),
        .c(enable),
        .out(out[2])
    );

    and_gate u_and3 (
        .a(in[1]),
        .b(in[0]),
        .c(enable),
        .out(out[3])
    );

endmodule
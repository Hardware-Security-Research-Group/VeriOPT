// NOT Gate Module
module not_gate (
    input  a,
    output y
);
    assign y = ~a;
endmodule

// AND Gate Module
module and_gate (
    input  a,
    input  b,
    input  c,
    output y
);
    assign y = a & b & c;
endmodule

// 2-to-4 Decoder Module
module decoder_2to4 (
    input  [1:0] in,       // Step 1: Input port declaration for 2-bit input
    input        enable,   // Step 1: Input port declaration for enable signal
    output [3:0] out       // Step 1: Output port declaration for 4-bit one-hot output
);

    // Step 2: Declare internal wires for NOT gate outputs
    wire not_in0, not_in1;

    // Step 3: Instantiate NOT gates for input bit inversion
    not_gate not_0 (
        .a(in[0]),
        .y(not_in0)
    );

    not_gate not_1 (
        .a(in[1]),
        .y(not_in1)
    );

    // Step 4: Instantiate AND gates for one-hot outputs
    and_gate and_0 (
        .a(not_in1),
        .b(not_in0),
        .c(enable),
        .y(out[0])
    );

    and_gate and_1 (
        .a(not_in1),
        .b(in[0]),
        .c(enable),
        .y(out[1])
    );

    and_gate and_2 (
        .a(in[1]),
        .b(not_in0),
        .c(enable),
        .y(out[2])
    );

    and_gate and_3 (
        .a(in[1]),
        .b(in[0]),
        .c(enable),
        .y(out[3])
    );

    // Step 5: Connect inputs and outputs - connections are implicit via module instantiation

endmodule
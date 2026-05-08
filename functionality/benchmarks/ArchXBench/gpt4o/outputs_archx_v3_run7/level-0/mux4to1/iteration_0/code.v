// 2-to-1 Multiplexer Module
module mux2to1 (
    input  a,      // Input a
    input  b,      // Input b
    input  sel,    // Select signal
    output y       // Output y
);
    // If sel is 0, y = a. If sel is 1, y = b.
    assign y = sel ? b : a;
endmodule

// 4-to-1 Multiplexer using 2-to-1 Multiplexers
module mux_4to1 (
    input  [3:0] in,  // 4-bit input bus
    input  [1:0] sel, // 2-bit select signal
    output out        // 1-bit output
);

    // Intermediate signals for the outputs of the first level of 2-to-1 MUXes
    wire mux_out1, mux_out2;

    // Step 1: First Level of 2-to-1 MUXes
    // MUX Instance u0: Select between in[0] and in[1] using sel[0]
    mux2to1 u0 (
        .a   (in[0]),
        .b   (in[1]),
        .sel (sel[0]),
        .y   (mux_out1)
    );

    // MUX Instance u1: Select between in[2] and in[3] using sel[0]
    mux2to1 u1 (
        .a   (in[2]),
        .b   (in[3]),
        .sel (sel[0]),
        .y   (mux_out2)
    );

    // Step 2: Second Level of 2-to-1 MUX
    // MUX Instance u2: Select between mux_out1 and mux_out2 using sel[1]
    mux2to1 u2 (
        .a   (mux_out1),
        .b   (mux_out2),
        .sel (sel[1]),
        .y   (out)
    );

endmodule
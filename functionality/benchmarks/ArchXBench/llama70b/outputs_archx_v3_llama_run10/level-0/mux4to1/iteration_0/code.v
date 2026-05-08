// Step 1: Define the 2-to-1 Multiplexer Module (mux2to1)
module mux2to1 (
    input  in0,
    input  in1,
    input  sel,
    output out
);
    // Implementation of the 2-to-1 multiplexer
    assign out = sel ? in1 : in0;
endmodule

// Step 2-5: Define the Top-Level Module (mux_4to1)
module mux_4to1 (
    input  [3:0] in,
    input  [1:0] sel,
    output       out
);
    // Step 2: Instantiate Two 2-to-1 Multiplexers for the First Level
    wire u0_out, u1_out; // outputs of the first-level multiplexers
    mux2to1 u0 (
        .in0(in[0]),     // input 0 of the first multiplexer
        .in1(in[1]),     // input 1 of the first multiplexer
        .sel(sel[0]),    // select signal of the first multiplexer
        .out(u0_out)     // output of the first multiplexer
    );
    mux2to1 u1 (
        .in0(in[2]),     // input 0 of the second multiplexer
        .in1(in[3]),     // input 1 of the second multiplexer
        .sel(sel[0]),    // select signal of the second multiplexer
        .out(u1_out)     // output of the second multiplexer
    );

    // Step 3: Instantiate a Third 2-to-1 Multiplexer for the Second Level
    mux2to1 u2 (
        .in0(u0_out),    // input 0 of the third multiplexer
        .in1(u1_out),    // input 1 of the third multiplexer
        .sel(sel[1]),    // select signal of the third multiplexer
        .out(out)        // output of the third multiplexer (final output)
    );
endmodule
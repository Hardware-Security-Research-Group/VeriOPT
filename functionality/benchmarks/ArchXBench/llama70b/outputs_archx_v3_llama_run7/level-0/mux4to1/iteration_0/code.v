// Step 1: Define the 2-to-1 Multiplexer Module
module mux2to1 (
    input  in0,
    input  in1,
    input  sel,
    output out
);
    // Implement the logic for the 2-to-1 multiplexer
    assign out = sel ? in1 : in0;
endmodule

// Step 2: Define the 4-to-1 Multiplexer Module
module mux_4to1 (
    input  [3:0] in,
    input  [1:0] sel,
    output       out
);
    // Step 3: First-Level Multiplexers
    // Instantiate two mux2to1 modules
    wire out_u0, out_u1;
    mux2to1 u0 (
        .in0(in[0]),  // Connect in[0] to u0
        .in1(in[1]),  // Connect in[1] to u0
        .sel(sel[0]), // Connect sel[0] to u0
        .out(out_u0)  // Connect output of u0 to out_u0
    );
    mux2to1 u1 (
        .in0(in[2]),  // Connect in[2] to u1
        .in1(in[3]),  // Connect in[3] to u1
        .sel(sel[0]), // Connect sel[0] to u1
        .out(out_u1)  // Connect output of u1 to out_u1
    );

    // Step 4: Second-Level Multiplexer
    // Instantiate a third mux2to1 module
    mux2to1 u2 (
        .in0(out_u0), // Connect out_u0 to u2
        .in1(out_u1), // Connect out_u1 to u2
        .sel(sel[1]), // Connect sel[1] to u2
        .out(out)     // Connect output of u2 to final output
    );
endmodule
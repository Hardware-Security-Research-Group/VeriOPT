// Step 1: Define the 2-to-1 Multiplexer Module
module mux2to1 (
    input  in0,
    input  in1,
    input  sel,
    output out
);
    // Implementation of the 2-to-1 multiplexer
    assign out = sel ? in1 : in0;
endmodule

// Step 4: Define the 4-to-1 Multiplexer Module
module mux_4to1 (
    input  [3:0] in,
    input  [1:0] sel,
    output out
);
    // Step 2: Design the First Level of the 4-to-1 Multiplexer
    // Instantiate two instances of the mux2to1 module
    wire u0_out, u1_out;
    mux2to1 u0 (
        .in0(in[0]),  // Connect in[0] to the in0 port of u0
        .in1(in[1]),  // Connect in[1] to the in1 port of u0
        .sel(sel[0]), // Connect sel[0] to the sel port of u0
        .out(u0_out)  // Connect the out port of u0 to u0_out
    );
    mux2to1 u1 (
        .in0(in[2]),  // Connect in[2] to the in0 port of u1
        .in1(in[3]),  // Connect in[3] to the in1 port of u1
        .sel(sel[0]), // Connect sel[0] to the sel port of u1
        .out(u1_out)  // Connect the out port of u1 to u1_out
    );

    // Step 3: Design the Second Level of the 4-to-1 Multiplexer
    // Instantiate a third instance of the mux2to1 module
    mux2to1 u2 (
        .in0(u0_out), // Connect the out port of u0 to the in0 port of u2
        .in1(u1_out), // Connect the out port of u1 to the in1 port of u2
        .sel(sel[1]), // Connect sel[1] to the sel port of u2
        .out(out)    // Connect the out port of u2 to the final output
    );
endmodule
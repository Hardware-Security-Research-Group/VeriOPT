// Step 1: Define the 2-to-1 Multiplexer Module (mux2to1)
module mux2to1 (
    input  in0, 
    input  in1, 
    input  sel, 
    output out
);
    // Implement the 2-to-1 multiplexer logic
    assign out = sel ? in1 : in0;
endmodule

// Step 2: Define the 4-to-1 Multiplexer Module (mux_4to1)
module mux_4to1 (
    input  [3:0] in,
    input  [1:0] sel,
    output       out
);
    // Step 3: Instantiate Two 2-to-1 Multiplexers for the First Level
    wire out0, out1;
    mux2to1 u0 (.in0(in[0]), .in1(in[1]), .sel(sel[0]), .out(out0));
    mux2to1 u1 (.in0(in[2]), .in1(in[3]), .sel(sel[0]), .out(out1));

    // Step 4: Instantiate One 2-to-1 Multiplexer for the Second Level
    mux2to1 u2 (.in0(out0), .in1(out1), .sel(sel[1]), .out(out));
endmodule
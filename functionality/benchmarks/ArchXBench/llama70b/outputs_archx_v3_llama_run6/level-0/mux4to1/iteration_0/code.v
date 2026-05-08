// Step 1: Define the 2-to-1 multiplexer module
module mux2to1 (
    input  a,
    input  b,
    input  sel,
    output out
);
    // Implementation of 2-to-1 MUX
    assign out = sel ? b : a;
endmodule

// Step 2: Define the 4-to-1 multiplexer module
module mux_4to1 (
    input  [3:0] in,
    input  [1:0] sel,
    output       out
);
    // Step 3: Instantiate two 2-to-1 multiplexers for the first level
    // First level: two mux2to1 units select between in[0] & in[1] and in[2] & in[3], both driven by sel[0]
    wire out0, out1; // outputs of the first level multiplexers
    mux2to1 u0 (.a(in[0]), .b(in[1]), .sel(sel[0]), .out(out0)); // select between in[0] and in[1]
    mux2to1 u1 (.a(in[2]), .b(in[3]), .sel(sel[0]), .out(out1)); // select between in[2] and in[3]

    // Step 4: Instantiate one 2-to-1 multiplexer for the second level
    // Second level: one mux2to1 selects between the two first-level outputs, driven by sel[1]
    mux2to1 u2 (.a(out0), .b(out1), .sel(sel[1]), .out(out)); // select between out0 and out1
endmodule
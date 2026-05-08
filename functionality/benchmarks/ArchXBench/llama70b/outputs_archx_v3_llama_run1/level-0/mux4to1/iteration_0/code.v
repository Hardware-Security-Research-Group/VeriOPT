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

// Step 2: Define the 4-to-1 Multiplexer Module
module mux_4to1 (
    input  [3:0] in,
    input  [1:0] sel,
    output       out
);
    // Step 3: Instantiate the first two 2-to-1 multiplexers
    // to select between in[0] and in[1] and between in[2] and in[3]
    wire out0, out1; // Declare wires for the outputs of the first two multiplexers
    mux2to1 u0 (.in0(in[0]), .in1(in[1]), .sel(sel[0]), .out(out0)); // Instantiate the first multiplexer
    mux2to1 u1 (.in0(in[2]), .in1(in[3]), .sel(sel[0]), .out(out1)); // Instantiate the second multiplexer
    
    // Step 4: Instantiate the final 2-to-1 multiplexer
    // to select between the outputs of the first two multiplexers
    mux2to1 u2 (.in0(out0), .in1(out1), .sel(sel[1]), .out(out)); // Instantiate the final multiplexer
endmodule
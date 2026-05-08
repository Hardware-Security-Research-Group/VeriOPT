module mux2to1 (
    input wire sel,
    input wire in0,
    input wire in1,
    output wire out
);
    // Implementing a 2-to-1 multiplexer
    assign out = sel ? in1 : in0;
endmodule

module TopModule (
    input wire c,    // Input c
    input wire d,    // Input d
    output wire [3:0] mux_in // 4-bit output mux_in
);
    wire cd0, cd1, cd2, cd3;

    // Step 1: Generate intermediate signals for each possible selector combination
    // mux_in[0]: ab = 00 -> from K-map, output is 1 when cd = 01, 10, 11

    // Step 2: Use 2-to-1 multiplexers to generate signals
    mux2to1 mux0_1 (.sel(d), .in0(1'b0), .in1(1'b1), .out(cd0)); // Select 1 when d=1 (cd=01,11)
    mux2to1 mux0_2 (.sel(c), .in0(cd0), .in1(1'b1), .out(mux_in[0])); // Select 1 when c=1 (cd=10,11)

    // mux_in[1]: ab = 01 -> from K-map, output is always 0
    assign mux_in[1] = 1'b0;

    // mux_in[2]: ab = 11 -> from K-map, output is 1 when cd = 11, 10
    mux2to1 mux2_1 (.sel(c), .in0(1'b0), .in1(1'b1), .out(cd2)); // Select 1 when c=1 (cd=10,11)
    mux2to1 mux2_2 (.sel(d), .in0(1'b0), .in1(cd2), .out(mux_in[2])); // Select 1 when d=1 (cd=11)

    // mux_in[3]: ab = 10 -> from K-map, output is 1 when cd = 00, 11, 10
    mux2to1 mux3_1 (.sel(c), .in0(1'b1), .in1(1'b0), .out(cd3)); // Select 1 when c=0 (cd=00)
    mux2to1 mux3_2 (.sel(d), .in0(cd3), .in1(1'b1), .out(mux_in[3])); // Select 1 when d=1 (cd=11,10)

endmodule
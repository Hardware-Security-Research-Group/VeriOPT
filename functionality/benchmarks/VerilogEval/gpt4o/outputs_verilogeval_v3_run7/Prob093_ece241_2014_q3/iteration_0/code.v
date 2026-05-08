module TopModule(
    input c,
    input d,
    output [3:0] mux_in
);

    // Implementation step 2: Determine mux_in values using the K-map
    // mux_in[0] corresponds to ab = 00, expression: mux_in[0] = (~c & d) | (c & d) | (c & ~d)
    wire mux_in0_temp1, mux_in0_temp2;
    assign mux_in0_temp1 = (~c & d) | (c & d);
    assign mux_in0_temp2 = c & ~d;
    assign mux_in[0] = mux_in0_temp1 | mux_in0_temp2;

    // mux_in[1] corresponds to ab = 01, expression: mux_in[1] = (~c & ~d)
    assign mux_in[1] = ~c & ~d;

    // mux_in[2] corresponds to ab = 11, expression: mux_in[2] = (c & d)
    assign mux_in[2] = c & d;

    // mux_in[3] corresponds to ab = 10, expression: mux_in[3] = (~c & ~d) | (c & d) | (c & ~d)
    wire mux_in3_temp1, mux_in3_temp2;
    assign mux_in3_temp1 = (~c & ~d) | (c & d);
    assign mux_in3_temp2 = c & ~d;
    assign mux_in[3] = mux_in3_temp1 | mux_in3_temp2;

endmodule